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
        Schema::create('articles', function (Blueprint $table) {
            $table->id();
            // $table->unsignedInteger("category_id");
            $table->string("title", 225);
            $table->longText('content');
            $table->enum('status',['draft', 'published'])->default('draft')->index('idx_articles_status');
            $table->timestamp('created_at')->useCurrent();
            $table->foreignId('category_id')->constrained('categories')->onDelete('restrict')->onUpdate('cascade');
            // $table->index('status', 'idx_articles_status');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('articles');
    }
};
