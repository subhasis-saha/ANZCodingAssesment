//
//  PostDetailViewModel.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation
import Combine

final class PostDetailViewModel: ObservableObject {
    @Published private(set) var post: Post

    init(post: Post) {
        self.post = post
    }
}
