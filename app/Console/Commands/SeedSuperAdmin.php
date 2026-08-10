<?php

namespace App\Console\Commands;

use App\Models\User;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Hash;

class SeedSuperAdmin extends Command
{
    protected $signature = 'app:seed-super-admin';
    protected $description = 'Create or reset the default superadmin account';

    public function handle(): int
    {
        $user = User::updateOrCreate(
            ['email' => 'superadmin@polmed.ac.id'],
            [
                'username' => 'superadmin',
                'name' => 'Super Administrator',
                'password' => Hash::make('password'),
                'role' => 'super_admin',
                'is_active' => true,
            ]
        );

        $this->info('Superadmin account ready: ' . $user->email);

        return self::SUCCESS;
    }
}
