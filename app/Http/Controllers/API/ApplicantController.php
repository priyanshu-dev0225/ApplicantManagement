<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Applicant;
use Illuminate\Http\Request;
use App\Http\Requests\UpdateApplicantRequest;
use Illuminate\Support\Str;

class ApplicantController extends Controller
{
    // List applicants with pagination
    
public function index(Request $request)
{
    $validated = $request->validate([
        'per_page' => ['nullable', 'integer', 'min:1', 'max:100'],
        'skill' => ['nullable', 'string', 'max:100'],
        'designation' => ['nullable', 'string', 'max:255'],
        'min_experience' => ['nullable', 'numeric', 'min:0', 'max:100'],
        'max_experience' => ['nullable', 'numeric', 'min:0', 'max:100'],
    ]);

    if (
        isset($validated['min_experience'], $validated['max_experience']) &&
        $validated['min_experience'] > $validated['max_experience']
    ) {
        return response()->json([
            'success' => false,
            'message' => 'Minimum experience cannot exceed maximum experience.',
        ], 422);
    }

    $perPage = $validated['per_page'] ?? 10;

    $query = Applicant::with([
        'skills',
        'resumes',
        'experiences',
        'educations',
    ]);

    // Search by skill
    if (!empty($validated['skill'])) {
        $query->whereHas('skills', function ($q) use ($validated) {
            $q->where('name', 'LIKE', '%' . $validated['skill'] . '%');
        });
    }

    // Search by designation
    if (!empty($validated['designation'])) {
        $query->where(
            'current_designation',
            'LIKE',
            '%' . $validated['designation'] . '%'
        );
    }

    // Filter minimum experience
    if (isset($validated['min_experience'])) {
        $query->where(
            'total_experience',
            '>=',
            $validated['min_experience']
        );
    }

    // Filter maximum experience
    if (isset($validated['max_experience'])) {
        $query->where(
            'total_experience',
            '<=',
            $validated['max_experience']
        );
    }

    $applicants = $query
        ->latest()
        ->paginate($perPage)
        ->withQueryString();

    return response()->json([
        'success' => true,
        'message' => 'Applicants fetched successfully.',
        'data' => $applicants,
    ]);
}


    // View individual applicant details
    public function show(int $id)
    {
        $applicant = Applicant::with([
            'skills',
            'resumes',
            'experiences',
            'educations',
        ])->find($id);

        if (!$applicant) {
            return response()->json([
                'success' => false,
                'message' => 'Applicant not found.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'message' => 'Applicant details fetched successfully.',
            'data' => $applicant,
        ]);
    }

    public function update(UpdateApplicantRequest $request, int $id)
{
    $applicant = Applicant::find($id);

    if (!$applicant) {
        return response()->json([
            'success' => false,
            'message' => 'Applicant not found.',
        ], 404);
    }

    $data = $request->validated();

    if (array_key_exists('email', $data) && $data['email'] !== null) {
        $data['email'] = Str::lower(trim($data['email']));

        $emailExists = Applicant::where('email', $data['email'])
            ->where('id', '!=', $applicant->id)
            ->exists();

        if ($emailExists) {
            return response()->json([
                'success' => false,
                'message' => 'This email already belongs to another applicant.',
            ], 422);
        }
    }

    if (array_key_exists('phone', $data) && $data['phone'] !== null) {
        $data['phone'] = preg_replace('/\D+/', '', $data['phone']);
    }

    $applicant->update($data);

    return response()->json([
        'success' => true,
        'message' => 'Applicant updated successfully.',
        'data' => $applicant->fresh(),
    ]);
}
}
