<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // 10 adet rastgele kullanıcı oluşturma döngüsü
        for ($i = 1; $i <= 10; $i++) {
            DB::table('users')->insert([
                'name' => 'Test User ' . $i,
                'email' => "user{$i}@fastapp.com",
                'email_verified_at' => now(),
                'password' => Hash::make('password'), // Tüm şifreler "password"
                'remember_token' => Str::random(10),
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }
    }
}
