//
//  Coin.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
struct Coin: Identifiable, Decodable {
    let id: String
    let symbol: String
    let name: String
    let image: String
    let currentPrice: Double
    
    enum CodingKeys: String, CodingKey {
        case id, symbol, name, image
        case currentPrice = "current_price"
    }
}
