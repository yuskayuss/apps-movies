<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class MovieSeeder extends Seeder
{
    public function run(): void
    {
        DB::table('movies')->insert([
            [
                'title' => 'Avengers: Endgame',
                'description' => 'Setelah peristiwa yang menghancurkan...',
                'duration' => 181,
                'release_date' => '2019-04-24',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'title' => 'Spider-Man: No Way Home',
                'description' => 'Peter Parker meminta Doctor Strange...',
                'duration' => 148,
                'release_date' => '2021-12-15',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
    }
}