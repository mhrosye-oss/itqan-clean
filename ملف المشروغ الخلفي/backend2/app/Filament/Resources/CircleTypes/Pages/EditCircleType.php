<?php

namespace App\Filament\Resources\CircleTypes\Pages;

use App\Filament\Resources\CircleTypes\CircleTypeResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditCircleType extends EditRecord
{
    protected static string $resource = CircleTypeResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\Action::make('back')
                ->label('رجوع')
                ->url(CircleTypeResource::getUrl('index'))
                ->color('gray'),
        ];
    }
}
