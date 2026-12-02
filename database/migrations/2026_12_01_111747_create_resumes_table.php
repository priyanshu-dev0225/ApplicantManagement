<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('resumes', function (Blueprint $table) {

            $table->id();

            $table->foreignId('applicant_id')
                ->nullable()
                ->constrained('applicants')
                ->nullOnDelete();

            $table->string('original_name');

            $table->string('file_path');

            $table->string('mime_type');

            $table->unsignedBigInteger('file_size');

            $table->string('file_hash', 64)->nullable()->unique();

            $table->string('status')->default('pending');

            $table->unsignedInteger('attempts')->default(0);

            $table->text('error_message')->nullable();

            $table->timestamp('processed_at')->nullable();

            $table->timestamps();

            $table->index('status');

        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('resumes');
    }
};
