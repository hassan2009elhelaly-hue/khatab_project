<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

use Illuminate\Database\Eloquent\Relations\HasMany;

class child_vaccinations extends Model
{
    //
    protected $guarded = [];
public function notifications()
{
    return $this->hasMany(notifications::class);
}

    }
