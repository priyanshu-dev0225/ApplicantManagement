<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Requests\UploadResumeRequest;
use App\Models\Resume;
use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use App\Jobs\ProcessResumeJob;
use OpenApi\Attributes as OA;


class ResumeController extends Controller
{

#[OA\Post(
    path: '/api/resumes/upload',
    operationId: 'uploadResumes',
    tags: ['Resumes'],
    summary: 'Upload multiple resumes',
    description: 'Upload multiple PDF, DOC or DOCX resumes. Each valid resume is stored and queued for background processing.',
    security: [['bearerAuth' => []]],
    requestBody: new OA\RequestBody(
        required: true,
        content: new OA\MediaType(
            mediaType: 'multipart/form-data',
            schema: new OA\Schema(
                required: ['resumes[]'],
                properties: [
                    new OA\Property(
                        property: 'resumes[]',
                        type: 'array',
                        items: new OA\Items(type: 'string', format: 'binary')
                    ),
                ]
            )
        )
    ),
    responses: [
        new OA\Response(response: 202, description: 'Resume upload process completed'),
        new OA\Response(response: 401, description: 'Unauthenticated'),
        new OA\Response(response: 403, description: 'Access denied'),
        new OA\Response(response: 422, description: 'Invalid file or validation error'),
    ]
)]

    public function upload(UploadResumeRequest $request)
    {
        $results = [];

        foreach ($request->file('resumes') as $file) {

            $fileHash = hash_file('sha256', $file->getRealPath());

            // Check whether this exact file was uploaded before
            $existingResume = Resume::where('file_hash', $fileHash)->first();

            if ($existingResume) {
                $results[] = [
                    'file' => $file->getClientOriginalName(),
                    'status' => 'duplicate',
                    'message' => 'This resume has already been uploaded.',
                    'resume_id' => $existingResume->id,
                ];

                continue;
            }

            // Store file privately
            $filePath = $file->store('resumes', 'applicant_resumes');

            try {

                $resume = DB::transaction(function () use ($file, $fileHash, $filePath) {

                    return Resume::create([
                        'original_name' => $file->getClientOriginalName(),
                        'file_path' => $filePath,
                        'mime_type' => $file->getMimeType(),
                        'file_size' => $file->getSize(),
                        'file_hash' => $fileHash,
                        'status' => 'pending',
                    ]);

                });

                ProcessResumeJob::dispatch($resume->id)->afterCommit();

                $results[] = [
                    'file' => $file->getClientOriginalName(),
                    'status' => 'uploaded',
                    'message' => 'Resume uploaded successfully.',
                    'resume_id' => $resume->id,
                ];

            } catch (QueryException $error) {

                // Remove the stored file if its database insert failed
                Storage::disk('applicant_resumes')->delete($filePath);

                // Handle a duplicate upload that happened at the same time
                $existingResume = Resume::where('file_hash', $fileHash)->first();

                if ($existingResume) {
                    $results[] = [
                        'file' => $file->getClientOriginalName(),
                        'status' => 'duplicate',
                        'message' => 'This resume has already been uploaded.',
                        'resume_id' => $existingResume->id,
                    ];

                    continue;
                }

                throw $error;
            }
        }

        return response()->json([
            'success' => true,
            'message' => 'Resume upload process completed.',
            'data' => $results,
        ], 202);
    }
}