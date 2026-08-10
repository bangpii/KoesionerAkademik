<?php
require __DIR__.'/vendor/autoload.php';
$app = require __DIR__.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$user = App\Models\User::where('email', 'superadmin@polmed.ac.id')->first();
if (!$user) {
    echo "NO_USER\n";
    exit;
}

echo "EMAIL=" . $user->email . "\n";
echo "ROLE=" . $user->role . "\n";
echo "PASSWORD_HASH=" . $user->password . "\n";

echo "CHECK_PLAIN=" . (Illuminate\Support\Facades\Hash::check('password', $user->password) ? 'yes' : 'no') . "\n";
echo "CHECK_LEGACY=" . (($user->password === 'password') ? 'yes' : 'no') . "\n";
