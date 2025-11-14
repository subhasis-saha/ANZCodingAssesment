//
//  PostListView.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import SwiftUI

struct PostListView: View {
    @StateObject var viewModel: PostListViewModel

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading posts...")
                } else if let errorMessage = viewModel.errorMessage {
                    ErrorView(
                        message: errorMessage,
                        onRetry: viewModel.refreshData
                    )
                } else {
                    listView
                }
            }
            .navigationTitle("Posts")
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search titles"
            )
        }
        .task {
            await viewModel.getPosts()
        }
    }

    private var listView: some View {
        List {
            if viewModel.filteredPosts.isEmpty {
                Text("No posts found")
                    .foregroundColor(.secondary)
            } else {
                ForEach(viewModel.filteredPosts) { post in
                    NavigationLink {
                        let detailVM = PostDetailViewModel(post: post)
                        PostDetailView(viewModel: detailVM)
                    } label: {
                        PostCellView(post: post)
                    }
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }
            }
        }
        .listStyle(.plain)
        .refreshable {
            viewModel.refreshData()
        }
    }
}

#Preview {
    PostListView(
        viewModel: PostListViewModel(
            useCase: GetPostsUseCase(repo: MockPostRepository())
        )
    )
}
