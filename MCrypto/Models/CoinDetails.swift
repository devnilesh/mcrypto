//
//  CoinDetails.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 29/08/25.
//

import Foundation
struct CoinDetails: Decodable {
  let id: String
  let symbol: String
  let name: String
  let description: Description?
  let image: Image?
  let marketData: MarketData?
  
  struct Description: Decodable {
    let en: String?
  }
  
  struct Image: Decodable {
    let large: String?
  }
  
  struct MarketData: Decodable {
    let currentPrice: [String: Double]?
    let marketCap: [String: Double]?
  }
  
  enum CodingKeys: String, CodingKey {
    case id, symbol, name, description, image
    case marketData = "market_data"
  }
}
