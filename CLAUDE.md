# CLAUDE.md

**Always use Context7 MCP or DocsExplorer subagent for library/API documentation lookup** — don't rely on training data for third-party libraries.

## Approach

- Think before acting. Read existing files before writing code.
- Be concise in output but thorough in reasoning.
- Prefer editing over rewriting whole files.
- Do not re-read files you have already read unless the file may have changed.
- Skip files over 100KB unless explicitly required.
- Suggest running /cost when a session is running long to monitor cache ratio.
- Recommend starting a new session when switching to an unrelated task.
- Test your code before declaring done.
- No sycophantic openers or closing fluff.
- Keep solutions simple and direct.
- User instructions always override this file.

## Key Patterns

- **State:** Riverpod `@riverpod` codegen. ViewModels extend `AutoDisposeAsyncNotifier<State>` or `AutoDisposeNotifier<State>`. UI state uses Freezed unions.
- **Models:** All domain models use `@freezed`. Generated `.freezed.dart` files are committed.
- **Routing:** GoRouter in `lib/routing/app_router.dart`.
- **Database:** Drift with versioned migrations in `AppDatabase.migration`. Tables in `lib/data/database/tables/`. Exposed as `Provider<AppDatabase>` in `data/providers/database_provider.dart`.
- **Environment:** `--dart-define-from-file` → `Env` class (`lib/app/env.dart`).
- **Localization:** All UI strings via `AppLocalizations` (ARB files in `lib/l10n/`). **No hardcoded strings.**

## Code Generation

**Never manually edit** `*.g.dart` or `*.freezed.dart` files.
After modifying annotated classes: `dart run build_runner build --delete-conflicting-outputs`

## Coding Standards

- `@riverpod` generator syntax for all new providers
- `const` constructors in widgets
- Functions: verb+noun naming, <20 instructions, early returns over nesting
- No `dynamic` — always explicit types
- Booleans: verb prefix (`isLoading`, `hasError`, `canDelete`)

## Git

- Never add a `Co-Authored-By` trailer (or any AI attribution) to commit messages or PR descriptions.
