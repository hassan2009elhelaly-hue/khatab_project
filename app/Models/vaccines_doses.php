<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasMany;

class vaccines_doses extends Model
{
    //
    protected $guarded = [];
    public function vaccines():HasMany{
        return $this->hasMany(vaccines::class,'vaccine_id');
    }
    public function children():BelongsToMany{
        return $this->BelongsToMany(children::class,'child_vaccinations','child_id','does_id');
    }
}
