<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class notification_responses extends Model
{
    //
    protected $guarded = [];
public function notification()
{
    return $this->belongsTo(notifications::class);
}
}