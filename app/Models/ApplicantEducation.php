<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ApplicantEducation extends Model
{
    protected $table = 'applicant_educations';

    protected $fillable = [
        'applicant_id',
        'qualification',
        'institution',
        'specialization',
        'passing_year',
    ];

    protected function casts(): array
    {
        return [
            'passing_year' => 'integer',
        ];
    }

    public function applicant(): BelongsTo
    {
        return $this->belongsTo(Applicant::class);
    }
}
