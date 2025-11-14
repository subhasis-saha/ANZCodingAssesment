# ANZCodingAssesment (SwiftUI, Clean Architecture)

Simple iOS app that fetches and displays posts from a public API (https://jsonplaceholder.typicode.com/posts).

## Technologies
- Swift 6
- SwiftUI
- Combine (for state publishing & bindings)
- Swift Concurrency (async/await for network calls)
- XCTest for unit tests

## Architecture
- Clean / MVVM:
  - Networking layer (NetworkService protocol + URLSession implementation)
  - Repository layer (PostsRepository) - abstracts fetching posts
  - ViewModels (PostListViewModel, PostDetailViewModel) - expose `@Published` state for UI
  - Views (SwiftUI) - observe view models and render UI
- Dependency Injection via initializer injection (NetworkService injected into DataSource, DataSource injected into Repository, Repository injected into UseCase, UseCase injected into view models)

## How to run
1. Checkout the files from this repo and open in XCode.
2. Run `⌘R`.
3. Run tests with `⌘U`.
