<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class notifications extends Model
{
    //
    protected $guarded = [];
 public function user():BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function childVaccination():BelongsTo
    {
        return $this->belongsTo(child_vaccinations::class);
    }
    public function responses()
{
    return $this->hasMany(notification_responses::class);
}
}