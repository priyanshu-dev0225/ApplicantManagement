<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UploadResumeRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        return [
            'resumes' => ['required', 'array', 'min:1', 'max:10'],
            'resumes.*' => [
                'required',
                'file',
                'mimes:pdf,doc,docx',
                'max:10240',
            ],
        ];
    }

    public function messages(): array
    {
        return [
            'resumes.required' => 'Please select at least one resume.',
            'resumes.max' => 'You can upload a maximum of 10 resumes at a time.',
            'resumes.*.mimes' => 'Only PDF, DOC and DOCX files are allowed.',
            'resumes.*.max' => 'Each resume must be 10 MB or smaller.',
        ];
    }
}