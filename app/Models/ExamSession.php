<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ExamSession extends Model
{
    protected $fillable = [
        'user_id',
        'course_id',
        'question_order',
    ];

    protected $casts = [
        'question_order' => 'array',
    ];
}
