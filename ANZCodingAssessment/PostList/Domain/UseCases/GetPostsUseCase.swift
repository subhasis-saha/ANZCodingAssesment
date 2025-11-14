//
//  GetPostsUseCase.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

protocol GetPostsUseCaseProtocol {
    func execute() async throws -> [Post]
}


final class GetPostsUseCase: GetPostsUseCaseProtocol {
    
    private let repo: PostRepositoryProtocol
    
    init(repo: PostRepositoryProtocol) {
        self.repo = repo
    }
    
    func execute() async throws -> [Post] {
        try await repo.getPosts()
    }
}
