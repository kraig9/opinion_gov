# AI Coding Agent Instructions for Opinion Gov

## Project Overview
This is a **Rails 8.0.3** application named "Opinion Gov" - a fresh Rails app with modern tooling including Hotwire (Turbo + Stimulus), Tailwind CSS, and the new Solid backend stack. The application is in early development with minimal custom code beyond Rails defaults.

## Architecture & Technology Stack

### Core Stack
- **Rails 8.0.3** with SQLite3 database
- **Hotwire**: Turbo Rails + Stimulus for SPA-like interactions
- **Tailwind CSS**: Utility-first styling with live reloading via `tailwindcss:watch`
- **Propshaft**: Modern asset pipeline (replaces Sprockets)
- **Importmap**: ES modules without bundling

### Solid Backend Stack (Production-Ready)
This app uses Rails' new "Solid" trilogy for background processing and caching:
- **Solid Queue**: Database-backed job processing (replaces Redis-based adapters)
- **Solid Cache**: Database-backed caching
- **Solid Cable**: Database-backed Action Cable for WebSockets

**Key Configuration**: In production, Solid Queue runs inside Puma via `SOLID_QUEUE_IN_PUMA=true` environment variable.

### Database Architecture
Three separate SQLite databases for concerns separation:
- `storage/development.sqlite3` - Main application data
- `db/cache_schema.rb` - Solid Cache storage
- `db/queue_schema.rb` - Solid Queue job storage
- `db/cable_schema.rb` - Solid Cable WebSocket data

## Development Workflow

### Local Development
- **Start server**: `bin/dev` (uses Foreman to run both Rails server and Tailwind watcher)
- **Rails console**: `bin/rails console`
- **Database**: `bin/rails db:migrate`, `bin/rails db:seed`
- **Tests**: Standard Rails testing with Capybara/Selenium for system tests

### Code Quality Tools
- **Brakeman**: Security scanner (`bin/brakeman`)
- **RuboCop**: Rails Omakase style guide (`bin/rubocop`)
- **Debug gem**: Enhanced debugging with `debugger` calls

### Asset Pipeline
- Tailwind CSS compiled via `bin/rails tailwindcss:watch`
- Application CSS at `app/assets/stylesheets/application.css`
- Tailwind config builds to `app/assets/builds/tailwind.css`
- JavaScript via importmap with controllers in `app/javascript/controllers/`

## Deployment & Production

### Kamal Deployment
Configured for deployment with **Kamal** (Docker-based):
- `config/deploy.yml` - Main deployment configuration
- Uses Docker multi-stage builds via `Dockerfile`
- SSL termination via proxy with Let's Encrypt
- Environment variables injected via `.kamal/secrets`

### Production Optimizations
- Bootsnap precompilation for faster boot times
- Asset precompilation with dummy secret key
- Thruster for HTTP caching and compression
- Modern browser targeting (`allow_browser versions: :modern`)

## Application Structure

### Current State
The application is **minimal** with only Rails defaults:
- No custom controllers beyond `ApplicationController`
- No custom models beyond `ApplicationRecord`
- No defined routes except health check (`/up`)
- Layout uses Tailwind with container classes

### Conventions to Follow
- **Modern Rails patterns**: Leverage Rails 8 features and conventions
- **Hotwire-first**: Prefer Turbo Frames/Streams over JavaScript
- **Tailwind utilities**: Use utility classes, avoid custom CSS
- **SQLite by default**: Optimized for single-server deployment

## Key Files for Context
- `config/application.rb` - App configuration and autoloading
- `Procfile.dev` - Development process management
- `config/deploy.yml` - Production deployment settings
- `app/views/layouts/application.html.erb` - Main layout with Tailwind
- `bin/dev` - Development startup script

## Development Guidelines
1. Follow Rails 8 conventions and use new features (Solid stack, allow_browser, etc.)
2. Implement features with Hotwire patterns before reaching for custom JavaScript
3. Use Tailwind utility classes and maintain responsive design
4. Leverage SQLite optimizations and multiple database setup
5. Consider Kamal deployment constraints when architecting features
6. Write system tests for user-facing features using Capybara