<?php

return [
    'gamification' => [
        'auto_approve_self_report' => (bool) env('ITQAN_GAMIFICATION_TRUST_SELF_REPORT', true),
    ],

    'levels' => [
        'thresholds' => [
            1 => 0,
            2 => 100,
            3 => 300,
            4 => 600,
            5 => 1000,
            6 => 1500,
            7 => 2100,
            8 => 2800,
            9 => 3600,
            10 => 4500,
        ],
        'titles' => [
            1 => 'مبتدئ',
            2 => 'مجتهد',
            3 => 'مواصل',
            4 => 'مثابر',
            5 => 'منتظم',
            6 => 'متميز',
            7 => 'متقدم',
            8 => 'مبدع',
            9 => 'رائد',
            10 => 'قمة',
        ],
    ],
];
