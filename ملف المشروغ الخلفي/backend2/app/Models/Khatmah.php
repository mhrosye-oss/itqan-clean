<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Khatmah extends Model
{
    protected $table = 'khatmahs';

    public const UPDATED_AT = null;

    protected $fillable = [
        'name',
        'access_code',
        'creator_name',
        'total_pages',
    ];

    public function members(): HasMany
    {
        return $this->hasMany(KhatmahMember::class, 'khatmah_id');
    }
}
