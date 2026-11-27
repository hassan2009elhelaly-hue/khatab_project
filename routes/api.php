<?php

use App\Http\Controllers\Articales\ArticalesController;
// use App\Http\Controllers\Auth\Auth;
use App\Http\Controllers\Auth\AuthController;
use App\Http\Controllers\Categories\CategoriesController;
use App\Http\Controllers\Children\ChildrenController;
use App\Http\Controllers\Vaccines\VaccineDosesController;
use App\Http\Controllers\Vaccines\VaccinesController;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');
//auth
route::controller(AuthController::class)->group(function () {
    route::post('/register','register')->middleware('guest');
    route::post('/login','login')->middleware('guest');
    route::post('logout','logout')->middleware('auth:sanctum');
});
// admin
route::middleware(['auth:sanctum', 'is.admin'])->group(function () {
route::prefix('admin')->controller(ChildrenController::class)->group(function () {
    route::post('/children/store', 'store');
    route::put('/children/update/{id}', 'update');
    route::delete('/children/delete/{id}', 'destroy');
    route::get('/children','index');
    route::get('/children/show/{id}','show');
});
route::prefix('admin')->controller(ArticalesController::class)->group(function () {
    route::post('/articles/store','store');
    route::put('/articles/update/{id}','update');
    route::delete('/articles/delete/{id}','destroy');
    route::get('/articles','index');
    route::get('/articles/show/{id}','show');
});
route::prefix('admin')->controller(CategoriesController::class)->group(function () {
    route::post('/category/store','store');
    route::put('/category/update/{id}','update');
    route::delete('/category/delete/{id}','destroy');
    route::get('/category','index');
    route::get('/category/show/{id}','show');
});
route::prefix('admin')->controller(VaccinesController::class)->group(function () {
    route::post('/vaccine/store','store');
    route::put('/vaccine/update/{id}','update');
    route::delete('/vaccine/delete/{id}','destroy');
    route::get('/vaccine','index');
    route::get('/vaccine/show/{id}','show');
});
route::prefix('admin')->controller(VaccinesController::class)->group(function () {
    route::post('/vaccine/store','store');
    route::put('/vaccine/update/{id}','update');
    route::delete('/vaccine/delete/{id}','destroy');
    route::get('/vaccine','index');
    route::get('/vaccine/show/{id}','show');
});
route::prefix('admin')->controller(VaccineDosesController::class)->group(function () {
    route::post('/vaccineDoses/store','store');
    route::put('/vaccineDoses/update/{id}','update');
    route::delete('/vaccineDoses/delete/{id}','destroy');
    route::get('/vaccineDoses','index');
    route::get('/vaccineDoses/show/{id}','show');
});
});

//patient

route::middleware(['auth:sanctum','admission'])->prefix('patient')->controller(ChildrenController::class)->group(function () {
     route::put('/children/update/{id}', 'update');
    route::delete('/children/delete/{id}', 'destroy');
    route::get('/children/show/{id}', 'show');
});
route::prefix('patient')->controller(ArticalesController::class)->group(function () {
    route::get('/articles','index');
       route::get('/articles/show/{id}','show');

});
route::prefix('patient')->controller(CategoriesController::class)->group(function () {
    route::get('/category','index');
    route::get('/category/show/{id}','show');

});
route::prefix('patient')->controller(VaccinesController::class)->group(function () {
    route::get('/vaccine','index');
    route::get('/vaccine/show/{id}','show');
});
route::prefix('patient')->controller(VaccineDosesController::class)->group(function () {
    route::get('/vaccineDoses','index');
      route::get('/vaccineDoses/show/{id}','show');
});