//
//  PostRemoteDataSource.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

class PostRemoteDataSource: PostDataSourceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func getPosts() async throws -> [PostRaw] {
        try await networkService.fetchData([PostRaw].self, from: Endpoints.posts)
    }
}
