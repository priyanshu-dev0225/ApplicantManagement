<?php

namespace App\Jobs;

use App\Models\Resume;
use App\Models\ProcessingLog;
use App\Services\ResumeTextExtractor;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Storage;
use Throwable;
use RuntimeException;
use App\Services\ApplicantResumeParser;
use App\Services\ApplicantDataSaver;
use Illuminate\Queue\Middleware\WithoutOverlapping;

class ProcessResumeJob implements ShouldQueue
{
    use Queueable;

    public int $tries = 3;

    public int $timeout = 120;

    public function middleware(): array
    {
        return [
            (new WithoutOverlapping($this->resumeId))
                ->releaseAfter(30)
                ->expireAfter(180),
        ];
    }

    public function __construct(public int $resumeId)
    {
    }

    public function backoff(): array
    {
        return [30, 120];
    }

    public function handle(
    ResumeTextExtractor $extractor,
    ApplicantResumeParser $resumeParser,
    ApplicantDataSaver $dataSaver
): void
{
    $resume = Resume::findOrFail($this->resumeId);

    $resume->update([
        'status' => 'processing',
        'error_message' => null,
    ]);

    $resume->increment('attempts');

    ProcessingLog::create([
        'resume_id' => $resume->id,
        'status' => 'processing',
        'message' => 'Resume text extraction started.',
    ]);

    $filePath = Storage::disk('applicant_resumes')
        ->path($resume->file_path);

    if (!file_exists($filePath)) {
        throw new RuntimeException('Stored resume file does not exist.');
    }

    // Step 1: Extract text from PDF/DOCX
    $extractedText = $extractor->extract($filePath);

    $resume->update([
        'extracted_text' => $extractedText,
    ]);

    ProcessingLog::create([
        'resume_id' => $resume->id,
        'status' => 'text_extracted',
        'message' => 'Resume text extracted successfully.',
    ]);

    // Step 2: Extract applicant information using PHP
    $applicantData = $resumeParser->extract($extractedText);

    // Step 3: Save structured information in database
    $applicant = $dataSaver->save($applicantData);

    // Step 4: Mark resume processing as completed
    $resume->update([
        'applicant_id' => $applicant->id,
        'status' => 'completed',
        'processed_at' => now(),
        'error_message' => null,
    ]);

    ProcessingLog::create([
        'resume_id' => $resume->id,
        'status' => 'completed',
        'message' => 'PHP resume parsing completed and applicant details saved successfully.',
    ]);
}

    public function failed(Throwable $exception): void
    {
        $resume = Resume::find($this->resumeId);

        if (!$resume) {
            return;
        }

        $resume->update([
            'status' => 'failed',
            'error_message' => $exception->getMessage(),
        ]);

        ProcessingLog::create([
            'resume_id' => $resume->id,
            'status' => 'failed',
            'message' => 'Resume processing failed after all retry attempts.',
            'error_details' => get_class($exception) . ': ' . $exception->getMessage(),
        ]);
    }
}