<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class categories extends Model
{
    //
    

    use HasFactory;

    protected $guarded = [];
public function articles():HasMany{
        return $this->hasMany(articles::class, 'category_id');
}
}
