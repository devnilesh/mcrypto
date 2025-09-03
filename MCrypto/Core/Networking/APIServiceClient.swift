//
//  APIServiceClient.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
import Combine

final class APIServiceClient: NetworkClient {
  private let session: URLSession
  
  init(session: URLSession = .shared) {
    self.session = session
  }
  
  func fetch<T: Decodable>(_ endpoint: Endpoint) -> AnyPublisher<T, NetworkError> {
    guard let url = endpoint.url else {
      return Fail(error: NetworkError.badURL).eraseToAnyPublisher()
    }
    
    var request = URLRequest(url: url)
    request.httpMethod = endpoint.method.rawValue
    
    for (key, value) in endpoint.headers {
      request.setValue(value, forHTTPHeaderField: key)
    }
    
    if let body = endpoint.body {
      request.httpBody = body
    }
    
    return session.dataTaskPublisher(for: request)
      .handleEvents(receiveOutput: { data, response in
        self.debugLog(request: request, data: data, response: response)
      })
      .tryMap { output in
        guard let response = output.response as? HTTPURLResponse else {
          throw NetworkError.unknown(nil)
        }
        
        // Validate status code
        guard (200..<300).contains(response.statusCode) else {
          throw NetworkError.serverError(statusCode: response.statusCode, data: output.data)
        }
        
        return output.data
      }
      .decode(type: T.self, decoder: JSONDecoder())
      .mapError { error in
        if let decodingError = error as? DecodingError {
          return .decodingError(decodingError)
        } else if let networkError = error as? NetworkError {
          return networkError
        } else if let urlError = error as? URLError {
          return .urlError(urlError)
        } else {
          return .unknown(error)
        }
      }
      .receive(on: DispatchQueue.main)
      .eraseToAnyPublisher()
  }
  
  private func debugLog(request: URLRequest, data: Data?, response: URLResponse?) {
  #if DEBUG
    print("➡️ Request: \(request.httpMethod ?? "") \(request.url?.absoluteString ?? "")")
    
    if let headers = request.allHTTPHeaderFields {
      print("➡️ Request Headers: \(headers)")
    }
    
    if let body = request.httpBody,
       let bodyString = String(data: body, encoding: .utf8) {
      print("➡️ Request Body: \(bodyString)")
    }
    
    if let httpResponse = response as? HTTPURLResponse {
      print("⬅️ Response Status: \(httpResponse.statusCode)")
      print("⬅️ Response Headers: \(httpResponse.allHeaderFields)")
    }
    
    if let data = data,
       let responseString = String(data: data, encoding: .utf8) {
      print("⬅️ Response Body: \(responseString)")
    }
  #endif
  }
}
