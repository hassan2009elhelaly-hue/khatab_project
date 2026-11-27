<?php

namespace Database\Factories;

use App\Models\Model;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<Model>
 */
class ChildrenFactory extends Factory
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
            'full_name'=>fake()->name,
            'date_of_birth'=>fake()->date,
            'gender'=>fake()->randomElement(['male', 'female']),
            'parent_id'=>fake()->numberBetween(1,10)
        ];
    }
}