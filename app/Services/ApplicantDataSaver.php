<?php

namespace App\Services;

use App\Models\Applicant;
use App\Models\Skill;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;

class ApplicantDataSaver
{
    public function save(array $data): Applicant
    {
        $validated = Validator::make($data, [
            'name' => ['required', 'string', 'max:255'],
            'email' => ['nullable', 'email', 'max:255'],
            'phone' => ['nullable', 'string', 'max:30'],
            'total_experience' => ['nullable', 'numeric', 'min:0', 'max:100'],
            'current_designation' => ['nullable', 'string', 'max:255'],
            'summary' => ['nullable', 'string'],

           'skills' => ['nullable', 'array'],

            'skills.*' => ['string', 'max:100'],

          'experiences' => ['nullable', 'array'],
            'experiences.*.company_name' => ['required', 'string', 'max:255'],
            'experiences.*.designation' => ['nullable', 'string', 'max:255'],
            'experiences.*.start_date' => ['nullable', 'date_format:Y-m-d'],
            'experiences.*.end_date' => ['nullable', 'date_format:Y-m-d'],
            'experiences.*.is_current' => ['required', 'boolean'],
            'experiences.*.description' => ['nullable', 'string'],

           'educations' => ['nullable', 'array'],
            'educations.*.qualification' => ['required', 'string', 'max:255'],
            'educations.*.institution' => ['nullable', 'string', 'max:255'],
            'educations.*.specialization' => ['nullable', 'string', 'max:255'],
            'educations.*.passing_year' => ['nullable', 'integer', 'min:1900', 'max:2100'],
        ])->validate();

        // Normalize email
        $validated['email'] = !empty($validated['email'])
            ? Str::lower(trim($validated['email']))
            : null;

        // Normalize phone by removing spaces, brackets and separators.
        // Keep the country code if it is present.
        $validated['phone'] = !empty($validated['phone'])
            ? preg_replace('/\D+/', '', $validated['phone'])
            : null;

        return DB::transaction(function () use ($validated) {

            $applicant = null;

            // First identify applicant using email.
            if (!empty($validated['email'])) {
                $applicant = Applicant::where(
                    'email',
                    $validated['email']
                )->first();
            }

            // If email did not match, try normalized phone.
            if (!$applicant && !empty($validated['phone'])) {
                $applicant = Applicant::where(
                    'phone',
                    $validated['phone']
                )->first();
            }

            if (!$applicant) {
                $applicant = new Applicant();
            }

            $applicantFields = [
                'name',
                'email',
                'phone',
                'total_experience',
                'current_designation',
                'summary',
            ];

            foreach ($applicantFields as $field) {
                if (
                    array_key_exists($field, $validated) &&
                    $validated[$field] !== null
                ) {
                    $applicant->{$field} = $validated[$field];
                }
            }

            $applicant->save();

            // Save skills without duplicate links.
            foreach ($validated['skills'] ?? [] as $skillName) {

                $skillName = trim($skillName);

                if ($skillName === '') {
                    continue;
                }

                // Find existing skill without case sensitivity.
                $skill = Skill::whereRaw(
                    'LOWER(name) = ?',
                    [Str::lower($skillName)]
                )->first();

                if (!$skill) {
                    $skill = Skill::create([
                        'name' => $skillName,
                    ]);
                }

                $applicant->skills()->syncWithoutDetaching([
                    $skill->id,
                ]);
            }

            // Save or update work experiences.
            foreach ($validated['experiences'] ?? [] as $experience) {

                $applicant->experiences()->updateOrCreate(
                    [
                        'company_name' => trim($experience['company_name']),
                        'designation' => $experience['designation'] ?? null,
                        'start_date' => $experience['start_date'] ?? null,
                    ],
                    [
                        'end_date' => $experience['end_date'] ?? null,
                        'is_current' => $experience['is_current'],
                        'description' => $experience['description'] ?? null,
                    ]
                );
            }

            // Save or update education records.
            foreach ($validated['educations'] ?? [] as $education) {

                $applicant->educations()->updateOrCreate(
                    [
                        'qualification' => trim($education['qualification']),
                        'institution' => $education['institution'] ?? null,
                        'passing_year' => $education['passing_year'] ?? null,
                    ],
                    [
                        'specialization' => $education['specialization'] ?? null,
                    ]
                );
            }

            return $applicant;
        }, 3);
    }
}
