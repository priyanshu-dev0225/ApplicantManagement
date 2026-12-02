<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use OpenApi\Attributes as OA;


class AuthController extends Controller
{
        // Login API

        #[OA\Post(
            path: '/api/login',
            operationId: 'login',
            tags: ['Authentication'],
            summary: 'Admin Login',
            requestBody: new OA\RequestBody(
                required: true,
                content: new OA\JsonContent(
                    required: ['email', 'password'],
                    properties: [
                        new OA\Property(property: 'email', type: 'string', format: 'email', example: 'admin@example.com'),
                        new OA\Property(property: 'password', type: 'string', format: 'password', example: 'password123'),
                    ]
                )
            ),
            responses: [
                new OA\Response(response: 200, description: 'Login successful'),
                new OA\Response(response: 401, description: 'Invalid email or password'),
                new OA\Response(response: 403, description: 'User is not authorized'),
                new OA\Response(response: 422, description: 'Validation error'),
                new OA\Response(response: 429, description: 'Too many login attempts'),
            ]
        )]

    public function login(Request $request)
    {
        $validated = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        $user = User::where('email', Str::lower(trim($validated['email'])))
            ->first();

        if (!$user || !Hash::check($validated['password'], $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid email or password',
            ], 401);
        }

        if ($user->role !== 'admin') {
            return response()->json([
                'success' => false,
                'message' => 'You are not authorized',
            ], 403);
        }

        $token = $user->createToken('applicant-management-token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'Login successful',
            'data' => [
                'user' => $user,
                'token' => $token,
            ],
        ], 200);
    }

    // Logout API

    #[OA\Post(
    path: '/api/logout',
    operationId: 'logout',
    tags: ['Authentication'],
    summary: 'Admin Logout',
    security: [['bearerAuth' => []]],
    responses: [
        new OA\Response(response: 200, description: 'Logout successful'),
        new OA\Response(response: 401, description: 'Unauthenticated'),
    ]
    )]

    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'success' => true,
            'message' => 'Logout successful',
        ], 200);
    }
}
