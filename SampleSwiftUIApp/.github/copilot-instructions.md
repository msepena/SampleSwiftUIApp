# Copilot Instructions for SampleSwiftUIApp

## Build, Test & Lint Commands

### Swift Package Manager

```bash
# Build for iOS
xcodebuild build -scheme SampleSwiftUIApp -destination 'generic/platform=iOS'

# Run all tests
xcodebuild test -scheme SampleSwiftUIApp -destination 'generic/platform=iOS'

# Run specific test suite
xcodebuild test -scheme SampleSwiftUIApp -only-testing:SampleSwiftUIAppTests/UserServiceTests -destination 'generic/platform=iOS'

# Run on simulator
xcodebuild -scheme SampleSwiftUIApp -destination 'platform=iOS Simulator,name=iPhone 15'

# Type checking (without building)
swift build -c debug 2>&1 | head -20
```

## Architecture Overview

### MVVM with SwiftUI

This project follows a strict **Model-View-ViewModel** pattern:

1. **Models** (`Sources/Models/`)
   - `User`: Main domain model, `Codable` for network serialization
   - `AppError`: Custom error enum with `LocalizedError` conformance for user-facing messages
   - Models are **dumb** - contain only data and computed properties, no logic

2. **Services** (`Sources/Services/`)
   - `UserService` (Singleton): Orchestrates user-related operations via the network
   - `NetworkService` (Singleton): Low-level HTTP client with generic `fetch<T>()` method
   - Services are **always `@MainActor`** to ensure UI thread safety
   - All service methods are `async throws` - never use callbacks

3. **ViewModels** (`Sources/ViewModels/`)
   - `@MainActor final class` - marked `final` to prevent accidental subclassing
   - `@ObservedObject` or `@StateObject` in views
   - Own a `@Published` state (data, loading, error)
   - Orchestrate service calls and transform data for views
   - Example: `ContentViewModel` manages user list state; `UserDetailViewModel` manages single user state

4. **Views** (`Sources/Views/`)
   - Use `@StateObject` for long-lived ViewModels (in root views)
   - Use `@ObservedObject` for inherited ViewModels (in subviews)
   - Handle presentation logic only (navigation, form state, UI animations)
   - Extract complex views into separate components
   - Use `#Preview` macros for SwiftUI previews (no Storyboards)

### Data Flow

```
User Action (e.g., button tap)
    ↓
View calls ViewModel method
    ↓
ViewModel calls Service (async/await)
    ↓
Service calls NetworkService
    ↓
Response updates @Published property
    ↓
SwiftUI re-renders View
```

### Navigation

- Uses `NavigationStack` (iOS 16+) with type-safe routing
- Navigation happens in Views, not ViewModels
- Deep linking supported via NavigationPath

## Key Conventions

### Naming

- **Files**: Match type name exactly (e.g., `UserService.swift` for `class UserService`)
- **ViewModels**: Suffix with `ViewModel` (e.g., `UserDetailViewModel`)
- **Views**: Suffix with `View` (e.g., `UserDetailView`)
- **Services**: Suffix with `Service` (e.g., `UserService`)
- **Models**: Use singular nouns (e.g., `User`, not `Users`)

### Property Ordering

```swift
@MainActor
final class MyViewModel: ObservableObject {
    // 1. @Published properties
    @Published var data: [Item] = []
    @Published var isLoading = false
    @Published var error: AppError?
    
    // 2. Private dependencies
    private let service = MyService.shared
    
    // 3. Methods in logical order (load first, then create/update/delete)
    func load() async { }
    func create() async { }
}
```

### Async/Await Patterns

Always use this pattern in ViewModels:

```swift
func loadData() async {
    isLoading = true
    defer { isLoading = false }  // Ensures flag resets even on error
    
    do {
        data = try await service.fetchData()
        error = nil
    } catch let err as AppError {
        error = err  // Already formatted
    } catch {
        error = AppError(error)  // Wrap raw errors
    }
}
```

### Error Handling

- Services throw `AppError` or raw errors
- ViewModels catch and store `AppError` in `@Published var error`
- Views display error via `error?.localizedDescription`
- Always provide a "Retry" button for transient errors

### SwiftUI Style

- Use `@Environment(\.dismiss)` to pop views (not `@Environment(\.presentationMode)`)
- Use view modifiers in logical order: layout → appearance → interaction → presentation
- Extract reusable components (threshold: ~150 lines per View)
- Use `#Preview` for all Views (no simulator testing for trivial layouts)

### Testing

- Unit test **ViewModels** with `@MainActor` annotation
- Unit test **Services** by mocking NetworkService
- Use `XCTest` - no external testing frameworks
- Async test example:

```swift
final class UserServiceTests: XCTestCase {
    func testFetchUserSucceeds() async throws {
        let user = try await service.getUser(id: "1")
        XCTAssertEqual(user.id, "1")
    }
}
```

### Singletons

- Services use lazy `static let shared` pattern:

```swift
final class UserService {
    static let shared = UserService()
    private init() { }
}
```

- Enables dependency injection in tests by creating new instances
- Always thread-safe with `@MainActor`

### No Third-Party Dependencies

- This is a pure SwiftUI + Foundation project
- All HTTP, JSON, and async handled by stdlib
- Extends URLSession for reusability

## File Structure Rules

```
Sources/
├── App/                    # Entry point only
├── Models/                 # Data structures (< 50 lines each)
├── Services/               # Singletons (stateless logic)
├── ViewModels/             # Observable state managers
└── Views/                  # Presentation layer
    └── User/               # Group related views by domain
    └── Common/             # Reusable components
```

- One type per file
- No View definitions in ViewModels
- No business logic in Views
- No UI references in Services
