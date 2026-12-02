<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Jobs\ProcessResumeJob;
use App\Models\Resume;
use App\Models\ProcessingLog;
use Illuminate\Support\Facades\Storage;
use OpenApi\Attributes as OA;


class ResumeProcessingController extends Controller
{
    // View resume processing status

#[OA\Get(
    path: '/api/resumes/{id}/status',
    operationId: 'getResumeStatus',
    tags: ['Resume Processing'],
    summary: 'Get resume processing status',
    security: [['bearerAuth' => []]],
    parameters: [
        new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer', example: 1)),
    ],
    responses: [
        new OA\Response(response: 200, description: 'Resume status fetched successfully'),
        new OA\Response(response: 404, description: 'Resume not found'),
        new OA\Response(response: 401, description: 'Unauthenticated'),
    ]
)]
    public function status(int $id)
    {
        $resume = Resume::find($id);

        if (!$resume) {
            return response()->json([
                'success' => false,
                'message' => 'Resume not found.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'resume_id' => $resume->id,
                'applicant_id' => $resume->applicant_id,
                'original_name' => $resume->original_name,
                'status' => $resume->status,
                'attempts' => $resume->attempts,
                'error_message' => $resume->error_message,
                'processed_at' => $resume->processed_at,
            ],
        ]);
    }

    // View resume processing logs

#[OA\Get(
    path: '/api/resumes/{id}/logs',
    operationId: 'getResumeLogs',
    tags: ['Resume Processing'],
    summary: 'Get resume processing logs',
    security: [['bearerAuth' => []]],
    parameters: [
        new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer', example: 1)),
    ],
    responses: [
        new OA\Response(response: 200, description: 'Resume logs fetched successfully'),
        new OA\Response(response: 404, description: 'Resume not found'),
        new OA\Response(response: 401, description: 'Unauthenticated'),
    ]
)]

    public function logs(int $id)
    {
        $resume = Resume::find($id);

        if (!$resume) {
            return response()->json([
                'success' => false,
                'message' => 'Resume not found.',
            ], 404);
        }

        $logs = ProcessingLog::where('resume_id', $resume->id)
            ->latest()
            ->get();

        return response()->json([
            'success' => true,
            'data' => $logs,
        ]);
    }

    // Reprocess a failed resume


#[OA\Post(
    path: '/api/resumes/{id}/reprocess',
    operationId: 'reprocessResume',
    tags: ['Resume Processing'],
    summary: 'Reprocess failed resume',
    description: 'Retry processing of a failed resume. The original file must exist.',
    security: [['bearerAuth' => []]],
    parameters: [
        new OA\Parameter(name: 'id', in: 'path', required: true, schema: new OA\Schema(type: 'integer', example: 1)),
    ],
    responses: [
        new OA\Response(response: 202, description: 'Resume queued for reprocessing'),
        new OA\Response(response: 404, description: 'Resume not found'),
        new OA\Response(response: 422, description: 'Resume cannot be reprocessed or original file is missing'),
        new OA\Response(response: 401, description: 'Unauthenticated'),
    ]
)]

    public function reprocess(int $id)
    {
        $resume = Resume::find($id);

        if (!$resume) {
            return response()->json([
                'success' => false,
                'message' => 'Resume not found.',
            ], 404);
        }

        if ($resume->status !== 'failed') {
            return response()->json([
                'success' => false,
                'message' => 'Only failed resumes can be reprocessed.',
            ], 422);
        }

        if (!Storage::disk('applicant_resumes')->exists($resume->file_path)) {
            return response()->json([
                'success' => false,
                'message' => 'Original resume file is missing.',
            ], 422);
        }

        $resume->update([
            'status' => 'pending',
            'attempts' => 0,
            'error_message' => null,
            'processed_at' => null,
        ]);

        ProcessingLog::create([
            'resume_id' => $resume->id,
            'status' => 'pending',
            'message' => 'Manual resume reprocessing requested.',
        ]);

        ProcessResumeJob::dispatch($resume->id);

        return response()->json([
            'success' => true,
            'message' => 'Resume has been queued for reprocessing.',
            'data' => [
                'resume_id' => $resume->id,
                'status' => 'pending',
            ],
        ], 202);
    }
}
