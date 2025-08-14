<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Jalankan seeder database.
     */
    public function run(): void
    {
        $this->call([
            MovieSeeder::class,
            TheatreSeeder::class,
            ShowtimeSeeder::class,
            // Jika ada seeder lain, tambahkan di sini
        ]);
    }
}