<?php

namespace DbLite\Admin;

use Illuminate\Support\ServiceProvider;
use DbLite\Admin\Services\DynamicDatabaseService;

class DbLiteAdminServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        $this->app->singleton(DynamicDatabaseService::class, function ($app) {
            return new DynamicDatabaseService();
        });
    }

    public function boot(): void
    {
        if ($this->app->runningInConsole()) {
            $this->publishes([
                __DIR__.'/../database/migrations/' => database_path('migrations'),
            ], 'dblite-migrations');
        }
    }
}
