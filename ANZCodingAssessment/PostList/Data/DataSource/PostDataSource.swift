//
//  PostDataSource.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

protocol PostDataSourceProtocol {
    func getPosts() async throws -> [PostRaw]
}
