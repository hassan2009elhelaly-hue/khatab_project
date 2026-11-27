<?php

namespace Database\Factories;

use App\Models\articles;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<articles>
 */
class articlesFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            //
              'title'=>fake()->title,
            'content'=>fake()->text,
            'status'=>fake()->randomElement(['draft', 'published']),
            'category_id'=>fake()->numberBetween(1,10)
        ];
    }
}
