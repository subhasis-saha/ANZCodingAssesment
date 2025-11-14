//
//  ApiError.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case invalidData
    case networkError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL: 
            return "Invalid URL."
        case .noData: 
            return "No data available."
        case .invalidData: 
            return "Data is not valid."
        case .networkError(let err):
            return err.localizedDescription
        }
    }
}
