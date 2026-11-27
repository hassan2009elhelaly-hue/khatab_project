<?php

namespace Database\Factories;

use App\Models\articles;
use App\Models\categories;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<articles>
 */
class articlesFactory extends Factory
{
    public function definition(): array
    {
        return [
            'title' => fake()->sentence(),
            'content' => fake()->text(),
            'status' => fake()->randomElement(['draft', 'published']),
            'category_id' => categories::inRandomOrder()->value('id') ?? categories::factory(),
        ];
    }
}
