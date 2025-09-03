//
//  FetchCoinUsecase.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
import Combine

protocol FetchCoinUsecaseProtocol {
  func execute() -> AnyPublisher<[Coin], NetworkError>
}

class FetchCoinUsecase: FetchCoinUsecaseProtocol {
  private let service: CoinGeckoListService
  
  init(service: CoinGeckoListService) {
    self.service = service
  }
  
  func execute() -> AnyPublisher<[Coin], NetworkError> {
    self.service.fetchMarkets()
  }
}

class MockFetchCoinUsecase: FetchCoinUsecaseProtocol {
  private let mockCoins: [Coin]
  
  init(coins: [Coin]) {
    self.mockCoins = coins
  }
  
  func execute() -> AnyPublisher<[Coin], NetworkError> {
    Just(mockCoins)
      .setFailureType(to: NetworkError.self)
      .eraseToAnyPublisher()
  }
}
