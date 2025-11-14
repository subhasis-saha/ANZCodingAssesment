//
//  NetworkService.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import Foundation

//Network Service Interface
protocol NetworkServiceProtocol {
    func fetchData<T: Decodable>(_ type: T.Type, from urlString: String) async throws -> T
}

final class NetworkService: NetworkServiceProtocol {
    func fetchData<T: Decodable>(_ type: T.Type, from urlString: String) async throws -> T {
        // check URL validation
        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }
        
        do {
            //API calling
            let (data, response) = try await URLSession.shared.data(from: url)

            // check HTTP URL Response
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.networkError(URLError(.badServerResponse))
            }

            switch httpResponse.statusCode {
            case 200...299:
                do {
                    let decoded = try JSONDecoder().decode(T.self, from: data)
                    return decoded
                } catch {
                    throw NetworkError.invalidData
                }
            case 404:
                throw NetworkError.noData
            default:
                throw NetworkError.networkError(URLError(.badServerResponse))
            }
        } catch {
            throw NetworkError.networkError(error)
        }
    }
}
