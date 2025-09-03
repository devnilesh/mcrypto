//
//  APIServiceMockClient.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
import Combine
import Foundation
import Combine

final class APIServiceMockClient: NetworkClient {
    private let mockData: Data?
    private let mockError: NetworkError?
    
    init(mockData: Data? = nil, mockError: NetworkError? = nil) {
        self.mockData = mockData
        self.mockError = mockError
    }
    
    func fetch<T: Decodable>(_ endpoint: Endpoint) -> AnyPublisher<T, NetworkError> {
        // If a mock error is provided, return it immediately
        if let error = mockError {
            return Fail(error: error).eraseToAnyPublisher()
        }
        
        // If no data is provided, return unknown error
        guard let data = mockData else {
            return Fail(error: NetworkError.unknown(NSError(
                domain: "No mock data provided",
                code: -1,
                userInfo: nil
            ))).eraseToAnyPublisher()
        }
        
        // Decode the mock data
        return Just(data)
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { error in
                if let decodingError = error as? DecodingError {
                    return NetworkError.decodingError(decodingError)
                } else {
                    return NetworkError.unknown(error)
                }
            }
            .eraseToAnyPublisher()
    }
}
