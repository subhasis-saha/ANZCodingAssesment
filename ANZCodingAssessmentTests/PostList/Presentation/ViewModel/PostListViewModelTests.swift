//
//  PostListViewModelTests.swift
//  ANZCodingAssessmentTests
//
//  Created by Subhasis Saha on 14/11/25.
//

import Testing
import XCTest
import Combine
@testable import ANZCodingAssessment

@MainActor
final class PostListViewModelTests: XCTestCase {
    
    var viewModel: PostListViewModel!
    var mockUseCase: MockGetPostsUseCase!
    var cancellables: Set<AnyCancellable>!
    
    override func setUp() {
        super.setUp()
        mockUseCase = MockGetPostsUseCase()
        viewModel = PostListViewModel(useCase: mockUseCase)
        cancellables = Set<AnyCancellable>()
    }
    
    override func tearDown() {
        viewModel = nil
        mockUseCase = nil
        cancellables = nil
        super.tearDown()
    }
    
    // MARK: - Test: Successful Posts Fetch
    func testGetPosts_Success() async {
        // Arrange
        let expectedPosts = [
            Post(id: 1, userId: 1, title: "Test Post 1", body: "Body 1"),
            Post(id: 2, userId: 1, title: "Test Post 2", body: "Body 2")
        ]
        mockUseCase.posts = expectedPosts
        
        // Act
        await viewModel.getPosts()
        
        // Assert
        XCTAssertEqual(viewModel.posts.count, 2)
        XCTAssertEqual(viewModel.posts, expectedPosts)
        XCTAssertEqual(viewModel.filteredPosts, expectedPosts)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
    }
    
    // MARK: - Test: Failed Posts Fetch
    func testGetPosts_Failure() async {
        // Arrange
        mockUseCase.shouldThrowError = true
        
        // Act
        await viewModel.getPosts()
        
        // Assert
        XCTAssertTrue(viewModel.posts.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }
    
    // MARK: - Test: Search with Valid Text
    func testSearch_WithValidText() async {
        // Arrange
        let posts = [
            Post(id: 1, userId: 1, title: "Swift Programming", body: "Body 1"),
            Post(id: 2, userId: 1, title: "iOS Development", body: "Body 2"),
            Post(id: 3, userId: 1, title: "SwiftUI Tutorial", body: "Body 3")
        ]
        mockUseCase.posts = posts
        await viewModel.getPosts()
        
        // Act
        viewModel.searchText = "Swift"
        
        // Wait for 1 sec
        try? await Task.sleep(nanoseconds: 100_000_000)
        
        // Assert
        XCTAssertEqual(viewModel.filteredPosts.count, 2)
        XCTAssertTrue(viewModel.filteredPosts.allSatisfy { $0.title.contains("Swift") })
    }
}

// MARK: - Mock Use Case
final class MockGetPostsUseCase: GetPostsUseCaseProtocol {
    var posts: [Post] = []
    var shouldThrowError = false
    
    func execute() async throws -> [Post] {
        if shouldThrowError {
            throw NetworkError.networkError(NSError(domain: "Test", code: -1))
        }
        
        return posts
    }
}

