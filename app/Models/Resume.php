<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Resume extends Model
{
    protected $table = 'resumes';

    protected $fillable = [
        'applicant_id',
        'original_name',
        'file_path',
        'mime_type',
        'file_size',
        'file_hash',
        'status',
        'attempts',
        'error_message',
        'processed_at',
        'extracted_text',
    ];

    protected function casts(): array
    {
        return [
            'file_size' => 'integer',
            'attempts' => 'integer',
            'processed_at' => 'datetime',
        ];
    }

    // One resume belongs to one applicant
    public function applicant(): BelongsTo
    {
        return $this->belongsTo(Applicant::class);
    }

    // One resume has many processing logs
    public function processingLogs(): HasMany
    {
        return $this->hasMany(ProcessingLog::class);
    }
}