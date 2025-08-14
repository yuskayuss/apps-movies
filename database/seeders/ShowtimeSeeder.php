<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class ShowtimeSeeder extends Seeder
{
    /**
     * Jalankan seeder database.
     */
    public function run(): void
    {
        // Asumsi Movie dengan ID 1 dan 2 sudah ada dari MovieSeeder
        // Asumsi Theatre dengan ID 1 dan 2 sudah ada dari TheatreSeeder
        
        DB::table('showtimes')->insert([
            [
                'movie_id' => 1, // 'Avengers: Endgame'
                'theatre_id' => 1, // 'Bioskop Central'
                'start_time' => '2024-05-15 14:00:00',
                'end_time' => '2024-05-15 17:01:00',
                'price' => 50000,
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'movie_id' => 2, // 'Spider-Man: No Way Home'
                'theatre_id' => 2, // 'Bioskop Mega'
                'start_time' => '2024-05-15 19:30:00',
                'end_time' => '2024-05-15 22:00:00',
                'price' => 60000,
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
    }
}