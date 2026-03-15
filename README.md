# Rick and Morty Characters

A SwiftUI app that displays characters from the [Rick and Morty API](https://rickandmortyapi.com). Browse, search, and filter characters with infinite scrolling and detailed character profiles.

## Requirements

- Xcode 26+
- iOS 26+
- No third-party dependencies

## Setup

1. Clone the repository
2. Open `RickandMortyCharacters.xcodeproj` in Xcode
3. Select a simulator or device and run (Cmd+R)

## Architecture

**MVVM** with protocol-based dependency injection:

```
UI Layer (SwiftUI Views)
    ↓
Domain Layer (ViewModels — @Observable)
    ↓
Data Layer (Repository → APIClient → URLSession)
```

### Key Decisions

- **Constructor-based DI**: All dependencies are injected via initializers. `APIClientProtocol` and `CharacterRepositoryProtocol` are the testable boundaries.
- **@Observable**: ViewModels use the `@Observable` macro for clean SwiftUI integration.
- **No Combine**: Search debounce uses `Task.sleep` + cancellation to avoid an extra framework dependency.
- **String-typed status**: `Character.status` is a `String` (not an enum) to avoid decode failures if the API adds new values.
- **@MainActor ViewModels**: ViewModels are explicitly annotated with `@MainActor` for compile-time thread safety, while data types remain nonisolated by default.

### Project Structure

```
RickandMortyCharacters/
├── Models/           Character DTOs, status filter enum
├── Networking/       APIClient protocol/impl, endpoint builder, error types
├── Repository/       CharacterRepository protocol/impl
├── ViewModels/       CharacterListViewModel, CharacterDetailViewModel
└── Views/            SwiftUI views (list, detail, row, filter, error, loading)
```

## Testing

Run tests with Cmd+U in Xcode.

- **CharacterListViewModelTests** — verifies load, search, filter, pagination, and error handling
- **CharacterRepositoryTests** — verifies API decoding and error propagation

All tests use mock implementations (no network calls).

## Features

- Character list with infinite scroll pagination
- Search by character name (debounced)
- Filter by status (Alive, Dead, Unknown)
- Character detail with image, status, species, gender, origin, location, and episode count
- Error states with retry
- Empty state for no results
