<?php

use Illuminate\Database\Migrations\Migration;

return new class extends Migration
{
    public function up(): void
    {
        try {
            \Illuminate\Support\Facades\Artisan::call('db:seed', ['--force' => true]);
        } catch (\Throwable $e) {
            throw new \RuntimeException('SEED ERROR: ' . $e->getMessage());
        }
    }

    public function down(): void {}
};
