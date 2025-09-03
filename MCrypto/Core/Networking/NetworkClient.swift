//
//  NetworkClient.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
import Combine

protocol NetworkClient {
  /// Generic fetch method returning a publisher for Decodable data
  func fetch<T: Decodable>(_ endpoint: Endpoint) -> AnyPublisher<T, NetworkError>
}
