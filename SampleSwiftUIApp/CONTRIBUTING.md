# Contributing to Sample SwiftUI App

## Code Style Guide

### Swift Style

- Use 4-space indentation
- Use `let` by default, `var` only when needed
- Explicitly mark `@escaping` closures
- Use `@MainActor` for all UI-related code
- Use async/await over Combine when possible

### Naming Conventions

- ViewModels: `{Feature}ViewModel` (e.g., `UserDetailViewModel`)
- Views: `{Feature}View` (e.g., `UserDetailView`)
- Services: `{Domain}Service` (e.g., `UserService`)
- Models: Use singular nouns (e.g., `User`, not `Users`)

### File Organization

- One main type per file
- Group related extensions in the same file
- Keep files under 300 lines

## Testing Requirements

- Write unit tests for ViewModels
- Write tests for Service methods that have logic
- Use `@MainActor` annotation in ViewModel tests
- Mock external dependencies (Network calls)

## Branch Naming

```
feature/add-user-search
bugfix/fix-crash-on-navigation
docs/update-readme
```

## Commit Messages

```
Add user search feature

- Implement search view
- Update UserService with search method
- Add UserSearchViewModel

Closes #42
```
