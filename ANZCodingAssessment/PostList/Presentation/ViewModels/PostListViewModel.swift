//
//  PostListViewModel.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Combine
import Foundation

final class PostListViewModel: ObservableObject {
    // MARK: - Published properties
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var posts: [Post] = []
    @Published var searchText: String = ""
    @Published private(set) var errorMessage: String?
    @Published private(set) var filteredPosts: [Post] = []

    // MARK: - Dependency of usecase
    private let getPostsUseCase: GetPostsUseCaseProtocol

    // MARK: - Combine
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Initialization
    init(useCase: GetPostsUseCaseProtocol) {
        self.getPostsUseCase = useCase
        setupSearch()
    }

    // MARK: - Get post data
    @MainActor
    func getPosts() async {
        isLoading = true
        defer {
            isLoading = false
        }

        do {
            let fetchedPosts = try await getPostsUseCase.execute()
            posts = fetchedPosts
            filteredPosts = fetchedPosts
        } catch {
            if let apiError = error as? NetworkError {
                errorMessage = apiError.errorDescription
            } else {
                errorMessage = error.localizedDescription
            }
        }
    }

    // MARK: - Search Setup
    private func setupSearch() {
        Publishers.CombineLatest($posts, $searchText)
            .receive(on: DispatchQueue.main)
            .map { posts, searchText in
                let trimmedSearchText = searchText.trimmingCharacters(
                    in: .whitespacesAndNewlines
                )

                //if trimmed search text is empty, return full list
                if trimmedSearchText.isEmpty {
                    return posts
                }

                //Regular expression: allow only letters, digits & space
                let validRegex = "^[A-Za-z0-9 ]*$"

                //if Special character detected in search text, return empty Array
                if trimmedSearchText.range(
                    of: validRegex,
                    options: .regularExpression
                ) == nil {
                    return []
                }

                return posts.filter {
                    $0.title.localizedCaseInsensitiveContains(trimmedSearchText)
                }
            }
            .assign(to: \.filteredPosts, on: self)
            .store(in: &cancellables)
    }

    // MARK: - Refresh data when required
    func refreshData() {
        Task {
            await getPosts()
        }
    }
}
