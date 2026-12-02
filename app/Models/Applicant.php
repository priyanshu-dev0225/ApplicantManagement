<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class Applicant extends Model
{

    protected $table = 'applicants';

    protected $fillable = [
        'name',
        'email',
        'phone',
        'total_experience',
        'current_designation',
        'summary',
    ];

    protected function casts(): array
    {
        return [
            'total_experience' => 'decimal:2',
        ];
    }

    // One applicant has many resumes
    public function resumes(): HasMany
    {
        return $this->hasMany(Resume::class);
    }

    // One applicant has many experiences
    public function experiences(): HasMany
    {
        return $this->hasMany(ApplicantExperience::class);
    }

    // One applicant has many educational records
    public function educations(): HasMany
    {
        return $this->hasMany(ApplicantEducation::class);
    }

    // Many applicants can have many skills
    public function skills(): BelongsToMany
    {
        return $this->belongsToMany(Skill::class, 'applicant_skills');
    }
}


