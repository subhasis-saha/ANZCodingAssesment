//
//  Post.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

struct Post: Identifiable, Equatable {
    let id: Int
    let userId: Int
    let title: String
    let body: String
    
    static var mockPost: Post = .init(id: 1,
                                      userId: 1,
                                      title: "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
                                      body: "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto")
}

extension Post {
    init(postRaw: PostRaw) {
        self.init(
            id: postRaw.id,
            userId: postRaw.userId,
            title: postRaw.title,
            body: postRaw.body
        )
    }
}
