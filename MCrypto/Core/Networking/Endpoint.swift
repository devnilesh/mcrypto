//
//  Endpoint.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//
import Foundation
struct Endpoint {
  let path: String
  let method: HTTPMethod
  let headers: [String: String]
  let queryItems: [URLQueryItem]
  let body: Data?
  
  init(
    path: String,
    method: HTTPMethod = .get,
    headers: [String: String] = [:],
    queryItems: [URLQueryItem] = [],
    body: Data? = nil
  ) {
    self.path = path
    self.method = method
    self.headers = headers
    self.queryItems = queryItems
    self.body = body
  }
  
  var url: URL? {
      var components = URLComponents(string: ServiceConstants.coinGeckoServiceURL)
      components?.path = ServiceConstants.version + path
      components?.queryItems = queryItems.isEmpty ? nil : queryItems
      return components?.url
  }
  
  enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
    case patch = "PATCH"
  }
}

extension Endpoint {
    static func jsonBody<T: Encodable>(_ model: T) -> Data? {
        try? JSONEncoder().encode(model)
    }
}
