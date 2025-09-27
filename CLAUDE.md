# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Structure

This repository contains a Nuxt.js 3 financial webinar application located in the `financial-webinar-nuxt/` directory. The main project uses Vue 3 with TypeScript and Tailwind CSS.

## Development Commands

Navigate to the `financial-webinar-nuxt/` directory first, then use these commands:

```bash
cd financial-webinar-nuxt
```

### Core Development
- `npm run dev` - Start development server at http://localhost:3000
- `npm run build` - Build for production
- `npm run preview` - Preview production build locally
- `npm run postinstall` - Generate Nuxt types (runs automatically after install)

### Code Quality
- `npm run lint` - Run ESLint
- `npm run lint:fix` - Fix ESLint issues automatically

## Tech Stack

- **Framework**: Nuxt.js 3 with Vue 3 Composition API
- **Language**: TypeScript
- **Styling**: Tailwind CSS with custom configuration
- **UI Components**: Headless UI for accessible components
- **Icons**: Heroicons
- **Linting**: ESLint with Nuxt recommended config

## Architecture Overview

The application follows Nuxt.js 3 conventions:
- `pages/` - File-based routing
- `components/` - Vue components with auto-import
- `layouts/` - Application layouts
- `composables/` - Vue composables for shared logic
- `assets/` - Static assets processed by build tools
- `public/` - Static files served directly

Key configurations:
- TypeScript strict mode enabled
- Tailwind CSS with custom theme configuration
- ESLint for code quality
- Auto-imports for Vue APIs and components

## Development Notes

- The project uses Nuxt 3's auto-import features for components and composables
- Tailwind CSS is configured with custom colors and component patterns
- All components should follow Vue 3 Composition API patterns
- TypeScript strict mode is enabled - ensure type safety