<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class HifzChallenge extends Model
{
    protected $table = 'hifz_challenges';

    public const UPDATED_AT = null;

    protected $fillable = [
        'name',
        'creator_name',
    ];

    public function members(): HasMany
    {
        return $this->hasMany(HifzMember::class, 'challenge_id');
    }
}
