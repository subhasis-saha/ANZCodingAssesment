//
//  PostRepositoryImpl.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

final class PostRepository: PostRepositoryProtocol {
    private let postDataSource: PostDataSourceProtocol

    init(postDataSource: PostDataSourceProtocol) {
        self.postDataSource = postDataSource
    }
    
    func getPosts() async throws -> [Post] {
        let postArr = try await postDataSource.getPosts()
        return postArr.map { Post(postRaw: $0) }
    }
}
