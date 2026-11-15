<?php
return [
    'credentials' => env('FIREBASE_CREDENTIALS') ?: (function () {
        $candidates = [
            storage_path('app/firebase/service-account.json'),
            storage_path('app/firebase/credentials.json'),
            storage_path('app/firebase-credentials.json'),
            storage_path('app/firebase_credentials.json'),
            base_path('firebase-credentials.json'),
            base_path('firebase/service-account.json'),
            base_path('firebase_credentials.json'),
        ];
        foreach ($candidates as $p) { if (is_file($p)) return $p; }
        return null;
    })(),
    'project_id' => env('FIREBASE_PROJECT_ID'),
];
