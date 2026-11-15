<?php
namespace App\Filament\Resources\CircleWhisperTemplates\Pages;
use App\Filament\Resources\CircleWhisperTemplates\CircleWhisperTemplateResource;
use Filament\Resources\Pages\ListRecords;
class ListCircleWhisperTemplates extends ListRecords {
    protected static string $resource = CircleWhisperTemplateResource::class;
    protected function getHeaderActions(): array { return []; }
}
