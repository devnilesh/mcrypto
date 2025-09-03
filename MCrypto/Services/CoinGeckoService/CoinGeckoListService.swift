//
//  CoinGeckoListService.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
import Combine

class CoinGeckoListService: CoinGeckoServiceProtocol {
  private let networkClient: NetworkClient
  
  init(networkClient: NetworkClient) {
    self.networkClient = networkClient
  }
  
  func fetchMarkets(vsCurrency: String = "usd", perPage: Int = 20, page: Int = 1) -> AnyPublisher<[Coin], NetworkError> {
    let endpoint = CoinGeckoEndpoints.markets(vsCurrency: vsCurrency, perPage: perPage, page: page).endPoint
    return networkClient.fetch(endpoint)
  }
  
  func coinDetails(id: String) -> AnyPublisher<CoinDetails, NetworkError> {
    let endpoint = CoinGeckoEndpoints.coinDetails(id: id).endPoint
    return networkClient.fetch(endpoint)
  }
}
