<?php

namespace Database\Seeders;

use App\Models\articles;
use App\Models\categories;
use App\Models\children;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        // User::factory()->create([
        //     'name' => 'Test User',
        //     'email' => 'test@example.com',
        // ]);
        // User::factory()->count(10)->create();
        // children::factory()->count(10)->create();
        // categories::factory()->count(10)->create();
        // articles::factory()->count(10)->create();
        $this->call([
            userseed::class,
        ]);
    }
}
