//
//  PostDetailView.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import SwiftUI

struct PostDetailView: View {
    @StateObject var viewModel: PostDetailViewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Post Id: \(viewModel.post.id)")
                    .font(.headline)
                
                Text("User Id: \(viewModel.post.userId)")
                    .font(.headline)
                
                Text(viewModel.post.title)
                    .font(.headline)
                
                Text(viewModel.post.body)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationTitle("Post Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    PostDetailView(viewModel: PostDetailViewModel(post: Post.mockPost))
}
