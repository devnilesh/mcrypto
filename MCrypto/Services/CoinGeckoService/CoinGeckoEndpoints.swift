//
//  CoinGeckoEndpoints.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
enum CoinGeckoEndpoints {
  case markets(vsCurrency: String, perPage: Int, page: Int)
  case coinDetails(id: String)
}

extension CoinGeckoEndpoints {
  var endPoint: Endpoint {
    switch self {
    case .markets(let vsCurrency, let perPage, let page):
      return Endpoint(path: "/coins/markets",
                      queryItems: [
                        URLQueryItem(name: "vs_currency", value: vsCurrency),
                        URLQueryItem(name: "order", value: "market_cap_desc"),
                        URLQueryItem(name: "per_page", value: "\(perPage)"),
                        URLQueryItem(name: "page", value: "\(page)"),
                        URLQueryItem(name: "sparkline", value: "false")
                      ]
      )
    case .coinDetails(id: let id):
      return Endpoint(
              path: "/coins/\(id)",
              queryItems: [
                URLQueryItem(name: "localization", value: "false"),
                URLQueryItem(name: "tickers", value: "false"),
                URLQueryItem(name: "market_data", value: "true"),
                URLQueryItem(name: "community_data", value: "false"),
                URLQueryItem(name: "developer_data", value: "false"),
                URLQueryItem(name: "sparkline", value: "false")
              ]
            )
    }
  }
}
