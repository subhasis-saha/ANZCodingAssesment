//
//  PostModel.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 14/11/25.
//

import Foundation

struct PostRaw: Decodable {
    let id: Int
    let userId: Int
    let title: String
    let body: String
}
