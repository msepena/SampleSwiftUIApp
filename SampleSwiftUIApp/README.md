# Sample SwiftUI App

A sample iOS SwiftUI application demonstrating modern iOS development patterns and conventions.

## Requirements

- iOS 16+
- Xcode 14+
- Swift 5.9+

## Quick Start

```bash
# Build
xcodebuild build -scheme SampleSwiftUIApp -destination 'generic/platform=iOS'

# Run tests
xcodebuild test -scheme SampleSwiftUIApp -destination 'generic/platform=iOS'

# Run on simulator
xcodebuild -scheme SampleSwiftUIApp -destination 'platform=iOS Simulator,name=iPhone 15'
```

## Project Structure

```
Sources/
├── App/
│   ├── SampleSwiftUIApp.swift       # App entry point
│   └── AppDelegate.swift            # App lifecycle
├── Views/
│   ├── ContentView.swift            # Main view
│   ├── User/
│   │   └── UserDetailView.swift
│   └── Common/
│       └── LoadingView.swift
├── ViewModels/
│   ├── ContentViewModel.swift
│   └── UserDetailViewModel.swift
├── Models/
│   ├── User.swift
│   └── AppError.swift
└── Services/
    ├── UserService.swift            # Data fetching
    └── NetworkService.swift         # HTTP client
```

## Architecture

This project uses **MVVM** with SwiftUI:

- **Views**: SwiftUI components that display UI and respond to user input
- **ViewModels**: `@ObservedObject` classes that manage view state and business logic
- **Models**: Codable structs for data representation
- **Services**: Singletons that handle networking and data operations

## Key Patterns

### ViewModel Pattern
```swift
@MainActor
final class UserDetailViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoading = false
    @Published var error: AppError?
    
    func loadUser(id: String) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            user = try await userService.getUser(id: id)
        } catch {
            self.error = AppError(error)
        }
    }
}
```

### View Integration
```swift
struct UserDetailView: View {
    @StateObject var viewModel = UserDetailViewModel()
    
    var body: some View {
        // UI code
    }
}
```

## Testing

```bash
# Run all tests
xcodebuild test -scheme SampleSwiftUIApp

# Run specific test class
xcodebuild test -scheme SampleSwiftUIApp -only-testing:SampleSwiftUIAppTests/UserServiceTests
```

## Code Style

- Use `@MainActor` for UI-related ViewModels
- Use `async/await` instead of callbacks
- Property observers only in `@ObservedObject` classes
- Keep Views focused on presentation logic
- Extract complex Views into smaller components
