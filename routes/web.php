<?php

use App\Http\Controllers\RijschoolController;
use App\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;

Route::get('/', [RijschoolController::class, 'index'])->name('rijschool.index');
Route::get('/instructeur/voertuigen/{id}', [RijschoolController::class, 'gebruikteVoertuigen'])->name('rijschool.voertuigen');
Route::get('/instructeur/{instructeurId}/beschikbaar', [RijschoolController::class, 'beschikbareVoertuigen'])->name('rijschool.beschikbaar');
Route::get('/koppel/{voertuigId}/{instructeurId}', [RijschoolController::class, 'koppelVoertuig'])->name('rijschool.koppel');
Route::get('/voertuig/edit/{id}/{instructeurId}', [RijschoolController::class, 'editVoertuig'])->name('rijschool.edit');
Route::post('/voertuig/update/{id}/{currentInstructeurId}', [RijschoolController::class, 'updateVoertuig'])->name('rijschool.update');
Route::get('/', function () {
    return view('welcome');
});

Route::get('/rijschool', [RijschoolController::class, 'index'])
    ->name('rijschool.index')
    ->middleware(['auth', 'role:rijschool']);

// Temporary public route to preview the instructeurs index without auth
Route::get('/instructeurs', [RijschoolController::class, 'index'])->name('rijschool.instructeurs.public');

Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';
