<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class articles extends Model
{
    //
    const UPDATED_AT = null;

    use HasFactory;
    protected $guarded = [];
public function categories():BelongsTo{
        return $this->BelongsTo(categories::class, 'category_id');
}
}
