# Agent Guidelines for Course Presentation Project

## Project Overview
This is a Typst presentation project for a course work defense on "Transport Route Catalog" application. The presentation uses the GUAP (Saint Petersburg State University of Aerospace Instrumentation) template.

## Build Commands
- **Compile**: `typst compile main.typ` (outputs main.pdf)
- **Watch mode**: `typst watch main.typ` (auto-recompile on changes)
- **No linting/testing**: This is a Typst document project

## Project Structure
- `main.typ` - Main presentation file with all slides
- `presentation-script.md` - Defense speech script in Russian
- `course/` - Submodule with the original course project source code
- `images/` - Screenshots and diagrams for the presentation
- `lib/guap-template.typ` - GUAP presentation template
- `lib/images/` - Template background images and logos

## Code Style

### Typst Conventions
- **Language**: Russian (lang: "ru")
- **Font**: Arial, 20pt base size
- **Imports**: Use named imports from lib/guap-template.typ
- **Color palette**: Use predefined GUAP colors (guap-blue, guap-dark-blue, guap-cyan, guap-magenta, guap-red)
- **Spacing**: Use v() for vertical spacing, leading: 0.5em for paragraphs
- **Margins**: margin-x = 1.25cm, margin-top = 100pt, margin-bottom = 40pt

### Naming Conventions
- **Functions**: kebab-case (e.g., slide-text-image, final-slide)
- **Variables**: kebab-case (e.g., guap-blue, margin-x)
- **Files**: kebab-case for .typ files

### Formatting
- **Indentation**: 2 spaces
- **Comments**: Use // for single-line comments
- **Content blocks**: Use square brackets [...] for content parameters

## Presentation Content Guidelines

### Slide Structure (Current Order)
1. Title slide (auto-generated from metadata)
2. Problem statement
3. Technologies (Java 17, JavaFX 21, SQLite, Gradle)
4. Architecture (Clean Architecture)
5. Project structure diagram
6. Database diagram
7. Implemented algorithms (Linear search, Insertion sort)
8. Screenshots (Main window, Add route, Search, Sort, Depots, Export)
9. Conclusions (Focus on local nature and scaling paths)
10. Final slide with contacts and QR code

### Image Guidelines
- Use `height: 100%` for full-screen screenshots
- Use `align(center + horizon)` for centering
- Screenshots are from the course project testing section
- Keep diagrams at 85% width for readability

### Content Principles
- Keep technical descriptions brief and clear
- Focus on educational aspects and learning outcomes
- Emphasize the project is a minimal local implementation
- Highlight paths for production-scale development:
  - Separate frontend/backend architecture
  - PostgreSQL instead of SQLite
  - Microservices, caching, message queues
  - Real-time monitoring and analytics

## Dependencies
- Typst packages (auto-installed):
  - `polylux:0.4.0` - presentation framework
  - `tiaoma:0.2.0` - QR code generation

## Git Submodules
- `course/` - The original course project repository at https://github.com/pank-suai/course
  - Contains source code, diagrams, and test screenshots
  - Use `git submodule update --init --recursive` to initialize

## Common Tasks
- **Adding slides**: Use slide templates from guap-template.typ
- **Updating images**: Copy from course/images/ to images/
- **Editing speech**: Modify presentation-script.md
- **Changing metadata**: Edit presentation.with() parameters in main.typ

