//
//  NetworkError.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
enum NetworkError: Error, LocalizedError {
      case badURL
      case urlError(URLError)
      case decodingError(DecodingError)
      case serverError(statusCode: Int, data: Data)
      case unknown(Error?)
  
  var errorDescription: String? {
    switch self {
    case .urlError(let err):
      return "URL Error: \(err.localizedDescription)"
    case .decodingError(let err):
      return "Parsing/Decoding Error: \(err.localizedDescription)"
    case .unknown(let err):
      return "Unkown Error: \(err?.localizedDescription ?? "")"
    case .badURL:
      return "Bad URL or malformed request"
    case .serverError(statusCode: let statusCode, data: let data):
      return "Server Error: \n Status Code: \(statusCode) \n Error: \(String(data: data, encoding: .utf8) ?? "Uknown")"
    }
  }
}
