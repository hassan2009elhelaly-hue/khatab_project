<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class children extends Model
{
    //
    use HasFactory;
    protected $guarded = [];
    const UPDATED_AT = null;
     public function user():BelongsTo{
        return $this->belongsTo(User::class,'parent_id');
    }
     public function vaccines_doses():BelongsToMany{
        return $this->belongsToMany(vaccines_doses::class,'child_vaccinations','child_id','does_id');
    }
}
