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
        Schema::create('notifications', function (Blueprint $table) {
            $table->id();
            // $table->unsignedInteger('user_id');
            // $table->unsignedInteger('child_vaccination_id');
            $table->text('message');
            $table->dateTime('scheduled_at');
            $table->dateTime('sent_at')->default(null);
            $table->enum('status',['pending', 'sent', 'failed'])->default('pending');
            $table->foreignId('user_id')
          ->constrained('users')
          ->cascadeOnDelete()
          ->cascadeOnUpdate();

    $table->foreignId('child_vaccination_id')
          ->constrained('child_vaccinations')
          ->cascadeOnDelete()
          ->cascadeOnUpdate();
            $table->index(['status', 'scheduled_at'],'idx_notifications_schedule');

            // $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('notifications');
    }
};