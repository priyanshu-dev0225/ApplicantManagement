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
        Schema::create('applicants', function (Blueprint $table) {

            $table->id();

            $table->string('name');

            $table->string('email')->nullable()->unique();

            $table->string('phone', 30)->nullable();

            $table->decimal('total_experience', 5, 2)->nullable();

            $table->string('current_designation')->nullable();

            $table->text('summary')->nullable();

            $table->timestamps();

            $table->index('current_designation');

        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('applicants');
    }
};
