<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class vaccines extends Model
{
    //
    protected $guarded = [];
    public function vaccines_doses():BelongsTo{
        return $this->belongsTo(vaccines_doses::class);
    }
}
