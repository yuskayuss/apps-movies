<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class TheatreSeeder extends Seeder
{
    /**
     * Jalankan seeder database.
     */
    public function run(): void
    {
        DB::table('theatres')->insert([
            [
                'name' => 'Bioskop Central',
                'location' => 'Jalan Merdeka No. 10',
                'capacity' => 150,
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'name' => 'Bioskop Mega',
                'location' => 'Jalan Pahlawan No. 5',
                'capacity' => 200,
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
    }
}