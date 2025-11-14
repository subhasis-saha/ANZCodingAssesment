//
//  PostCellView.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import SwiftUI

struct PostCellView: View {
    let post: Post
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(post.title)
                .font(.title3)
                .foregroundColor(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text(post.body)
                .font(.body)
                .lineLimit(2)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(
                    color: shadowColor,
                    radius: 5,
                    x: 0,
                    y: 5
                )
        )
    }

    private var shadowColor: Color {
        colorScheme == .dark
            ? Color.white.opacity(0.3)
            : Color.black.opacity(0.2)
    }
}

#Preview {
    PostCellView(post: Post.mockPost)
}
