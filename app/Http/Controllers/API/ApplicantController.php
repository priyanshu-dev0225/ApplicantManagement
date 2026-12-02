<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Applicant;
use Illuminate\Http\Request;
use App\Http\Requests\UpdateApplicantRequest;
use Illuminate\Support\Str;
use OpenApi\Attributes as OA;

class ApplicantController extends Controller
{
    // List applicants with pagination
    
#[OA\Get(
    path: '/api/applicants',
    operationId: 'getApplicants',
    tags: ['Applicants'],
    summary: 'Get all applicants',
    security: [['bearerAuth' => []]],
    parameters: [
        new OA\Parameter(name: 'per_page', in: 'query', required: false, schema: new OA\Schema(type: 'integer', example: 10)),
        new OA\Parameter(name: 'skill', in: 'query', required: false, schema: new OA\Schema(type: 'string', example: 'Laravel')),
        new OA\Parameter(name: 'designation', in: 'query', required: false, schema: new OA\Schema(type: 'string', example: 'Backend Developer')),
        new OA\Parameter(name: 'min_experience', in: 'query', required: false, schema: new OA\Schema(type: 'number', example: 2)),
        new OA\Parameter(name: 'max_experience', in: 'query', required: false, schema: new OA\Schema(type: 'number', example: 5)),
    ],
    responses: [
        new OA\Response(response: 200, description: 'Applicants fetched successfully'),
        new OA\Response(response: 401, description: 'Unauthenticated'),
        new OA\Response(response: 403, description: 'Access denied'),
        new OA\Response(response: 422, description: 'Invalid filters'),
    ]
)]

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

#[OA\Get(
    path: '/api/applicants/{id}',
    operationId: 'getApplicantById',
    tags: ['Applicants'],
    summary: 'Get applicant details',
    security: [['bearerAuth' => []]],
    parameters: [
        new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer', example: 1)),
    ],
    responses: [
        new OA\Response(response: 200, description: 'Applicant details fetched successfully'),
        new OA\Response(response: 404, description: 'Applicant not found'),
        new OA\Response(response: 401, description: 'Unauthenticated'),
    ]
)]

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


#[OA\Put(
    path: '/api/applicants/{id}',
    operationId: 'updateApplicantPut',
    tags: ['Applicants'],
    summary: 'Update applicant information',
    security: [['bearerAuth' => []]],
    parameters: [
        new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer', example: 1)),
    ],
    requestBody: new OA\RequestBody(
        required: true,
        content: new OA\JsonContent(properties: [
            new OA\Property(property: 'name', type: 'string', example: 'Rahul Sharma'),
            new OA\Property(property: 'email', type: 'string', example: 'rahul@gmail.com'),
            new OA\Property(property: 'phone', type: 'string', example: '9876543210'),
            new OA\Property(property: 'current_designation', type: 'string', example: 'Laravel Developer'),
            new OA\Property(property: 'total_experience', type: 'number', example: 2.5),
        ])
    ),
    responses: [
        new OA\Response(response: 200, description: 'Applicant updated successfully'),
        new OA\Response(response: 404, description: 'Applicant not found'),
        new OA\Response(response: 422, description: 'Validation error'),
    ]
)]
#[OA\Patch(
    path: '/api/applicants/{id}',
    operationId: 'updateApplicantPatch',
    tags: ['Applicants'],
    summary: 'Partially update applicant information',
    security: [['bearerAuth' => []]],
    parameters: [
        new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer', example: 1)),
    ],
    requestBody: new OA\RequestBody(
        required: true,
        content: new OA\JsonContent(properties: [
            new OA\Property(property: 'current_designation', type: 'string', example: 'Senior Laravel Developer'),
            new OA\Property(property: 'phone', type: 'string', example: '9876543210'),
        ])
    ),
    responses: [
        new OA\Response(response: 200, description: 'Applicant updated successfully'),
        new OA\Response(response: 404, description: 'Applicant not found'),
        new OA\Response(response: 422, description: 'Validation error'),
    ]
)]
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
