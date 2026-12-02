<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Jobs\ProcessResumeJob;
use App\Models\Resume;
use App\Models\ProcessingLog;
use Illuminate\Support\Facades\Storage;

class ResumeProcessingController extends Controller
{
    // View resume processing status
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
