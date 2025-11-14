//
//  DIContainer.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import SwiftUI

struct DIContainer {
    static func makePostListView() -> some View {
        let networkService = NetworkService()
        let dataSource = PostRemoteDataSource(networkService: networkService)
        let repo = PostRepository(postDataSource: dataSource)
        let getPostsUseCase = GetPostsUseCase(repo: repo)
        return PostListView(viewModel: PostListViewModel(useCase: getPostsUseCase))
    }
}
