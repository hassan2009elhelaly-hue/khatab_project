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
        Schema::create('notification_responses', function (Blueprint $table) {
            $table->id();
            // $table->unsignedInteger('notification_id');
            $table->enum('response',['yes','no']);
            $table->timestamp('responded_at')->useCurrent();
$table->foreignId('notification_id')
      ->constrained('notifications')
      ->cascadeOnDelete()
      ->cascadeOnUpdate();
       });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('notification_responses');
    }
};