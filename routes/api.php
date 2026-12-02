<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\AuthController;
use App\Http\Controllers\API\ApplicantController;
use App\Http\Controllers\API\ResumeProcessingController;
use Illuminate\Http\Request;
use App\Http\Controllers\API\ResumeController;

// Public API
Route::post('/login', [AuthController::class, 'login'])
    ->middleware('throttle:5,1');  //limits login attempts to five per minute per client according to Laravel's rate limiter

// Protected APIs
Route::middleware('auth:sanctum')->group(function () {

    Route::post('/logout', [AuthController::class, 'logout']);

    // Applicant and resume APIs.
     Route::middleware('admin')->group(function () {

        Route::post('/resumes/upload', [ResumeController::class, 'upload']);

        Route::get('/applicants', [ApplicantController::class, 'index']);

        Route::get('/applicants/{id}', [ApplicantController::class, 'show']);

        Route::put('/applicants/{id}', [ApplicantController::class, 'update']);

        Route::patch('/applicants/{id}', [ApplicantController::class, 'update']);

        Route::get('/resumes/{id}/status', [ResumeProcessingController::class, 'status']);

        Route::get('/resumes/{id}/logs', [ResumeProcessingController::class, 'logs']);

        Route::post('/resumes/{id}/reprocess', [ResumeProcessingController::class, 'reprocess']);

    });

});

// Route::middleware(['auth:sanctum', 'admin'])->get('/test-auth', function (Request $request) {

//     return response()->json([
//         'success' => true,
//         'message' => 'Authenticated successfully',
//         'user' => $request->user()
//     ]);

// });
