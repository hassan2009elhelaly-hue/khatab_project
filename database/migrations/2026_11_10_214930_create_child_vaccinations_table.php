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
        Schema::create('child_vaccinations', function (Blueprint $table) {
            $table->id();

            $table->date('due_date');
            $table->date('vaccination_date')->default(NULL);
            $table->enum('status', ['upcoming', 'completed'])->default('upcoming');
            $table->timestamp('created_at')->useCurrent();
$table->foreignId('child_id')
      ->constrained('childrens')
      ->cascadeOnDelete()
      ->cascadeOnUpdate();
$table->foreignId('dose_id')
      ->constrained('vaccines_doses')
      ->restrictOnDelete()
      ->cascadeOnUpdate();
      $table->unique(['child_id', 'dose_id'],'uq_child_dose');
            $table->index(['child_id', 'due_date'],'idx_child_due_date');
            $table->index(['status', 'due_date'],'idx_vaccination_status');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('child_vaccinations');
    }
};
