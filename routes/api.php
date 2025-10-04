<?php

use App\Models\User;
use Illuminate\Support\Facades\Route;

Route::get('/test', function () {
    return 2;
});
Route::get('/ping', function () {

    return response()->json(['message' => User::find(1)]);
});
