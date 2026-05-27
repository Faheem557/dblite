# db-lite-admin

Lightweight database admin functionality packaged for Laravel.

Installation

1) Local / development (path repository)

Add a `repositories` entry to your app `composer.json` pointing to the package path, then require it:

```json
"repositories": [
  {
    "type": "path",
    "url": "./packages/dblite/db-lite-admin"
  }
]
```

Then run:

```bash
composer require dblite/db-lite-admin:@dev
```

2) GitHub / Packagist

- Push this package to a public Git repository (e.g. `https://github.com/yourorg/db-lite-admin`).
- Submit the repo to Packagist or require the VCS repository in your app `composer.json`.

After install

- Register the provider in `config/app.php` (for Laravel < package discovery) or let auto-discovery handle it. The provider class is `DbLite\Admin\DbLiteAdminServiceProvider`.
- Publish migrations and run them:

```bash
php artisan vendor:publish --provider="DbLite\Admin\DbLiteAdminServiceProvider" --tag=dblite-migrations
php artisan migrate
```

Usage

- The package provides Eloquent models `DbLite\Admin\Models\DatabaseConnection` and `DbLite\Admin\Models\QueryHistory` and a service `DbLite\Admin\Services\DynamicDatabaseService`.
- Inject `DbLite\Admin\Services\DynamicDatabaseService` where needed or resolve it from the container.

Hosting & Publishing Guide

1. Create a Git repository and push the `packages/dblite/db-lite-admin` folder as the project root.
2. Add a proper `composer.json` (already included) and tag releases (e.g. `v1.0.0`).
3. Submit to Packagist (https://packagist.org) or instruct consumers to require your Git repository directly.

For Packagist: after pushing tags, Log into Packagist, submit the GitHub repo URL, and it will import tags as versions.

Automated hosting script

You can create and push a repository under your GitHub organization `FHMdeveloper` using the included PowerShell script.

Run from the package root:

```powershell
pwsh .\scripts\create_github_repo.ps1 -Org FHMdeveloper -Repo db-lite-admin -Visibility public
```

Requirements:
- `gh` (GitHub CLI) installed and authenticated — or set the environment variable `GITHUB_TOKEN` with a token that has `repo` and `admin:org` permissions for the organization.

CI: Packagist publish

The package includes a GitHub Actions workflow `.github/workflows/publish-packagist.yml` that will notify Packagist when you push a tag like `v1.0.0`.
Set repository secrets `PACKAGIST_USERNAME` and `PACKAGIST_TOKEN` before creating a release/tag.
