<?php

namespace App\Services;

use Carbon\Carbon;
use RuntimeException;

class ApplicantResumeParser
{
    private array $skillDictionary = [
        'PHP', 'Laravel', 'CodeIgniter', 'Symfony',
        'JavaScript', 'Node.js', 'Express.js', 'React.js',
        'Next.js', 'Vue.js', 'Angular',
        'HTML', 'CSS', 'Bootstrap', 'Tailwind CSS',
        'MySQL', 'PostgreSQL', 'MongoDB', 'Redis',
        'REST API', 'RESTful API', 'GraphQL',
        'Git', 'GitHub', 'Docker', 'Kubernetes',
        'AWS', 'Azure', 'Linux',
        'Python', 'Java', 'C++', 'C#',
        'TypeScript', 'jQuery', 'Redux',
        'WordPress', 'OOP', 'MVC',
    ];

    private array $sectionHeadings = [
        'experience',
        'work experience',
        'professional experience',
        'employment history',
        'career history',
        'education',
        'educational qualification',
        'academic qualification',
        'skills',
        'technical skills',
        'technical expertise',
        'projects',
        'certifications',
        'summary',
        'professional summary',
        'profile',
        'objective',
        'personal details',
        'contact',
        'achievements',
    ];

    public function extract(string $resumeText): array
    {
        $resumeText = trim($resumeText);

        if ($resumeText === '') {
            throw new RuntimeException('Resume text is empty.');
        }

        $lines = $this->getLines($resumeText);

        $experiences = $this->extractExperiences($resumeText);
        $educations = $this->extractEducations($resumeText);

        return [
            'name' => $this->extractName($lines),
            'email' => $this->extractEmail($resumeText),
            'phone' => $this->extractPhone($resumeText),
            'total_experience' => $this->extractTotalExperience($resumeText),
            'current_designation' => $this->extractCurrentDesignation($experiences),
            'summary' => $this->extractSummary($resumeText),
            'skills' => $this->extractSkills($resumeText),
            'experiences' => $experiences,
            'educations' => $educations,
        ];
    }

    private function getLines(string $text): array
    {
        $lines = preg_split('/\r\n|\r|\n/', $text);

        return array_values(array_filter(
            array_map('trim', $lines),
            fn ($line) => $line !== ''
        ));
    }

    private function extractName(array $lines): ?string
    {
        foreach (array_slice($lines, 0, 10) as $line) {
            if (
                str_contains($line, '@') ||
                preg_match('/https?:\/\/|www\./i', $line) ||
                preg_match('/\d{5,}/', $line)
            ) {
                continue;
            }

            if (preg_match('/^[a-zA-Z][a-zA-Z .\'-]{2,60}$/', $line)) {
                $excluded = [
                    'resume',
                    'curriculum vitae',
                    'profile',
                    'summary',
                    'objective',
                ];

                if (!in_array(strtolower(trim($line)), $excluded, true)) {
                    return $line;
                }
            }
        }

        return null;
    }

    private function extractEmail(string $text): ?string
    {
        preg_match(
            '/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/',
            $text,
            $matches
        );

        return $matches[0] ?? null;
    }

    private function extractPhone(string $text): ?string
    {
        preg_match_all(
            '/(?<!\d)(?:\+?\d{1,3}[-.\s]?)?(?:\d[-.\s]?){9,12}\d(?!\d)/',
            $text,
            $matches
        );

        foreach ($matches[0] ?? [] as $phone) {
            $digits = preg_replace('/\D/', '', $phone);

            if (strlen($digits) >= 10 && strlen($digits) <= 13) {
                return trim($phone);
            }
        }

        return null;
    }

    private function extractSkills(string $text): array
    {
        $foundSkills = [];

        foreach ($this->skillDictionary as $skill) {
            $pattern = '/(?<![a-zA-Z0-9])'
                . preg_quote($skill, '/')
                . '(?![a-zA-Z0-9])/i';

            if (preg_match($pattern, $text)) {
                $foundSkills[] = $skill;
            }
        }

        return array_values(array_unique($foundSkills));
    }

    
private function extractTotalExperience(string $text): ?float
{
    $patterns = [
        '/(\d+(?:\.\d+)?)\s*\+?\s*(?:years?|yrs?)\s+(?:of\s+)?experience/i',
        '/experience\s*[:\-]?\s*(\d+(?:\.\d+)?)\s*\+?\s*(?:years?|yrs?)/i',
        '/(\d+(?:\.\d+)?)\s*\+?\s*(?:years?|yrs?)\s+(?:in\s+)?(?:the\s+)?(?:IT|software|development)\s+(?:industry|field)/i',
    ];

    foreach ($patterns as $pattern) {
        if (preg_match($pattern, $text, $matches)) {
            return (float) $matches[1];
        }
    }

    return null;
}


    private function extractCurrentDesignation(array $experiences): ?string
    {
        foreach ($experiences as $experience) {
            if (
                $experience['is_current'] === true &&
                !empty($experience['designation'])
            ) {
                return $experience['designation'];
            }
        }

        return $experiences[0]['designation'] ?? null;
    }

    private function extractSummary(string $text): ?string
    {
        $lines = $this->getLines($text);
        $collecting = false;
        $summary = [];

        foreach ($lines as $line) {
            $heading = strtolower(trim($line, " \t\n\r\0\x0B:"));

            if (in_array($heading, [
                'summary',
                'professional summary',
                'profile',
                'professional profile',
                'objective',
                'career objective',
            ], true)) {
                $collecting = true;
                continue;
            }

            if ($collecting) {
                if (in_array($heading, $this->sectionHeadings, true)) {
                    break;
                }

                $summary[] = $line;
            }
        }

        $result = trim(implode(' ', $summary));

        return $result !== '' ? mb_substr($result, 0, 2000) : null;
    }

    private function extractExperiences(string $text): array
    {
        $lines = $this->getSectionLines($text, [
            'experience',
            'work experience',
            'professional experience',
            'employment history',
            'career history',
        ]);

        $experiences = [];

        foreach ($lines as $line) {
            $datePattern = '/((?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-z]*\.?\s+\d{4}|\d{4})\s*(?:-|–|—|to)\s*(Present|Current|Now|(?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-z]*\.?\s+\d{4}|\d{4})/i';

            if (!preg_match($datePattern, $line, $dateMatches, PREG_OFFSET_CAPTURE)) {
                continue;
            }

            $dateText = $dateMatches[0][0];
            $datePosition = $dateMatches[0][1];

            $beforeDate = trim(substr($line, 0, $datePosition));
            $afterDate = trim(substr($line, $datePosition + strlen($dateText)));

            $parts = preg_split('/\s*[|,]\s*/', $beforeDate);

            $parts = array_values(array_filter(
                array_map('trim', $parts)
            ));

            if (count($parts) >= 2) {
                $designation = $parts[0];
                $company = $parts[1];
            } else {
                $company = $parts[0] ?? '';

                if ($company === '') {
                    continue;
                }

                $designation = null;
            }

            $dateParts = preg_split('/\s*(?:-|–|—|to)\s*/i', $dateText);

            $startDate = $this->parseResumeDate($dateParts[0] ?? null);
            $endDateText = $dateParts[1] ?? null;

            $isCurrent = in_array(
                strtolower(trim((string) $endDateText)),
                ['present', 'current', 'now'],
                true
            );

            $endDate = $isCurrent
                ? null
                : $this->parseResumeDate($endDateText);

            if (!$startDate) {
                continue;
            }

            $experiences[] = [
                'company_name' => mb_substr($company, 0, 255),
                'designation' => $designation
                    ? mb_substr($designation, 0, 255)
                    : null,
                'start_date' => $startDate,
                'end_date' => $endDate,
                'is_current' => $isCurrent,
                'description' => $afterDate !== ''
                    ? mb_substr($afterDate, 0, 5000)
                    : null,
            ];
        }

        return $experiences;
    }

    private function extractEducations(string $text): array
    {
        $lines = $this->getSectionLines($text, [
            'education',
            'educational qualification',
            'academic qualification',
            'academic background',
        ]);

        $educations = [];

        $qualificationKeywords = [
            'bachelor',
            'master',
            'b.tech',
            'm.tech',
            'b.e.',
            'm.e.',
            'bca',
            'mca',
            'b.sc',
            'm.sc',
            'b.com',
            'm.com',
            'mba',
            'phd',
            'diploma',
            'intermediate',
            'higher secondary',
            'graduation',
        ];

        foreach ($lines as $line) {
            $lowerLine = strtolower($line);

            $isQualification = false;

            foreach ($qualificationKeywords as $keyword) {
                if (str_contains($lowerLine, $keyword)) {
                    $isQualification = true;
                    break;
                }
            }

            if (!$isQualification) {
                continue;
            }

            preg_match('/\b(19|20)\d{2}\b/', $line, $yearMatches);

            
$parts = preg_split('/\s*[|,]\s*/', $line);

$qualification = trim($parts[0] ?? $line);
$institution = isset($parts[1]) ? trim($parts[1]) : null;
$specialization = isset($parts[2]) ? trim($parts[2]) : null;

// If third value is a year, it is not a specialization.
if ($specialization && preg_match('/^(19|20)\d{2}$/', $specialization)) {
    $specialization = null;
}

$educations[] = [
    'qualification' => mb_substr($qualification, 0, 255),
    'institution' => $institution
        ? mb_substr($institution, 0, 255)
        : null,
    'specialization' => $specialization
        ? mb_substr($specialization, 0, 255)
        : null,
    'passing_year' => isset($yearMatches[0])
        ? (int) $yearMatches[0]
        : null,
];

        }

        return $educations;
    }

    private function getSectionLines(string $text, array $targetHeadings): array
    {
        $lines = $this->getLines($text);

        $collecting = false;
        $sectionLines = [];

        foreach ($lines as $line) {
            $heading = strtolower(trim($line, " \t\n\r\0\x0B:"));

            if (in_array($heading, $targetHeadings, true)) {
                $collecting = true;
                continue;
            }

            if ($collecting && in_array($heading, $this->sectionHeadings, true)) {
                break;
            }

            if ($collecting) {
                $sectionLines[] = $line;
            }
        }

        return $sectionLines;
    }

    private function parseResumeDate(?string $value): ?string
    {
        if (!$value) {
            return null;
        }

        $value = trim($value);
        $value = rtrim($value, '.');

        foreach (['M Y', 'M. Y', 'F Y', 'F. Y'] as $format) {
            try {
                $date = Carbon::createFromFormat($format, $value);

                if ($date !== false) {
                    // Resume usually provides month and year, not the exact day.
                    // Store the first day of that month for the SQL DATE column.
                    return $date->startOfMonth()->format('Y-m-d');
                }
            } catch (\Throwable $exception) {
                // Try the next supported format.
            }
        }

        if (preg_match('/^(19|20)\d{2}$/', $value)) {
            return $value . '-01-01';
        }

        return null;
    }
}
