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
        Schema::create('vaccines_doses', function (Blueprint $table) {
            $table->id();
            // $table->unsignedInteger("vaccine_id");
            $table->unsignedInteger("dose_number");
            $table->string('dose_name');
            $table->unsignedInteger('target_age_months');

    $table->foreignId('vaccine_id')
          ->constrained('vaccines')
          ->cascadeOnDelete()
          ->cascadeOnUpdate();
            $table->unique(['vaccine_id', 'dose_number']);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('vaccines_doses');
    }
};