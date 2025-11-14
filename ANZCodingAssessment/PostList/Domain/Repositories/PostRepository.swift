//
//  PostRepository.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

protocol PostRepositoryProtocol {
    func getPosts() async throws -> [Post]
}
