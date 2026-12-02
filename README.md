# Laravel Resume Management & Processing System

A Laravel-based backend application for managing applicants, uploading resumes, extracting candidate information, and processing resumes asynchronously using Laravel Queues.

The system provides RESTful APIs for applicant management, resume uploads, authentication, and automated resume data extraction.

## Features

- **API Authentication:** Secure API authentication for accessing protected endpoints.
- **Applicant Management:** Create, retrieve, and manage applicant information.
- **Resume Upload:** Upload candidate resumes in supported document formats.
- **Resume Parsing:** Extract candidate information from uploaded resumes.
- **Data Extraction:** Identify important information such as:
  - Candidate Name
  - Email Address
  - Phone Number
  - Total Experience
  - Current Designation
  - Professional Summary
  - Technical Skills
- **Asynchronous Processing:** Process uploaded resumes in the background using Laravel Queue Jobs.
- **Automatic Retry:** Retry failed resume processing jobs.
- **Processing Status:** Track resume processing status, including pending, completed, and failed.
- **Swagger API Documentation:** Interactive API documentation for testing and understanding endpoints.
- **Validation:** Validate uploaded files and extracted candidate information.

## Technologies Used

| Technology | Purpose |
|---|---|
| PHP | Backend programming language |
| Laravel | Backend framework |
| MySQL | Database |
| REST API | API communication |
| Swagger / OpenAPI | API documentation |
| Laravel Queues | Background job processing |
| PHPWord | Document text extraction |
| PDF Parser | PDF text extraction |
| Composer | PHP dependency management |

## Project Structure


ApplicantManagement/
│
├── app/
│   ├── Http/
│   │   └── Controllers/
│   │       └── API/
│   │
│   ├── Jobs/
│   │   └── ProcessResumeJob.php
│   │
│   ├── Models/
│   │
│   └── Services/
│       └── ApplicantResumeParser.php
│
├── config/
│
├── database/
│   ├── migrations/
│   └── seeders/
│
├── routes/
│   └── api.php
│
├── storage/
│
├── vendor/
│
├── .env.example
├── composer.json
└── README.md


## Installation and Setup

### 1. Clone the Repository


git clone https://github.com/priyanshu-dev0225/ApplicantManagement.git


Navigate into the project:


cd ApplicantManagement


### 2. Install Dependencies


composer install


### 3. Configure Environment

Copy the example environment file:


copy .env.example .env


Generate the application key:


php artisan key:generate


### 4. Configure Database

Update your `.env` file with your database credentials:


DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=applicant_management
DB_USERNAME=root
DB_PASSWORD=


Create the database in MySQL or phpMyAdmin.

### 5. Run Database Migrations


php artisan migrate


### 6. Create Storage Link


php artisan storage:link


### 7. Configure Queue

Set the queue connection in `.env`:


QUEUE_CONNECTION=database


If your Laravel installation does not already have a jobs table migration, generate it:


php artisan make:queue-table


Run migrations:


php artisan migrate


### 8. Start Laravel Server


php artisan serve


The application will be available at:


http://127.0.0.1:8000


## Background Job Processing

The system uses Laravel Queues to process uploaded resumes asynchronously.

When a resume is uploaded:

1. The API receives the resume file.
2. The resume is stored.
3. A processing job is dispatched to the queue.
4. The queue worker picks up the job.
5. Resume text is extracted from the uploaded document.
6. Candidate information and technical skills are identified.
7. Extracted information is validated and saved.
8. The resume processing status is updated.

### Start Queue Worker

Run the following command in a separate terminal:


php artisan queue:work


The queue worker must be running for background resume processing to execute.

### Retry Failed Jobs


php artisan queue:retry all


View failed jobs:


php artisan queue:failed


## API Documentation (Swagger)

The project uses Swagger through the L5-Swagger package to provide interactive API documentation.

After starting the Laravel server, access:


http://127.0.0.1:8000/api/documentation


Swagger provides an interface to:

- View available API endpoints.
- Understand request parameters.
- Check request and response structures.
- Upload resume files.
- Test API requests.
- View API responses and status codes.

## Resume Processing Workflow


        Resume Upload
              |
              v
       Store Resume File
              |
              v
       Dispatch Queue Job
              |
              v
       ProcessResumeJob
              |
              v
       Extract Resume Text
              |
              v
      ApplicantResumeParser
              |
              v
      Extract Candidate Data
              |
              v
       Validate Extracted Data
              |
              v
       Save Applicant Details
              |
              v
       Update Resume Status


## Supported Resume Information

The resume parser is designed to extract the following information:

| Field | Description |
|---|---|
| Name | Candidate's full name |
| Email | Candidate's email address |
| Phone | Candidate's contact number |
| Experience | Total professional experience |
| Designation | Current job designation |
| Summary | Professional summary |
| Skills | Technical skills such as PHP, Laravel, JavaScript, Node.js, MySQL, etc. |

Extraction accuracy depends on the structure, formatting, and text quality of the uploaded resume.

## API Testing

You can test the APIs using:

- Swagger UI
- Postman

For protected endpoints, authenticate first and provide the required authentication token according to the API authentication configuration.

For resume uploads, send the file using `multipart/form-data`.

## Error Handling

The application includes validation and error handling for:

- Invalid resume formats.
- Missing required fields.
- Resume text extraction failures.
- Invalid extracted candidate information.
- Queue processing failures.
- API authentication errors.

Failed background jobs can be inspected using Laravel's failed jobs commands.

## Future Improvements

- Improve resume parsing accuracy.
- Add advanced candidate search and filtering.
- Add duplicate applicant detection.
- Support additional resume formats.
- Implement AI-powered resume analysis.
- Add candidate ranking based on job requirements.

## Author

**Priyanshu**

GitHub: https://github.com/priyanshu-dev0225

## License

This project is intended for learning, development, and demonstration purposes.
