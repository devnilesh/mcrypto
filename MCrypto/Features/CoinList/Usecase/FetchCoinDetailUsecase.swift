//
//  FetchCoinDetailUsecase.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 29/08/25.
//

import Foundation
import Combine

protocol FetchCoinDetailsUsecaseProtocol {
  func execute(_ id: String) -> AnyPublisher<CoinDetails, NetworkError>
}

class FetchCoinDetailsUsecase: FetchCoinDetailsUsecaseProtocol {
  private let service: CoinGeckoListService
  
  init(service: CoinGeckoListService) {
    self.service = service
  }
  
  func execute(_ id: String) -> AnyPublisher<CoinDetails, NetworkError> {
    self.service.coinDetails(id: id)
  }
}

class MockFetchCoinDetailsUsecase: FetchCoinDetailsUsecaseProtocol {
  private let coinDetails: CoinDetails
  
  init(coinDetails: CoinDetails) {
    self.coinDetails = coinDetails
  }
  
  func execute(_ id: String) -> AnyPublisher<CoinDetails, NetworkError> {
    Just(coinDetails)
      .setFailureType(to: NetworkError.self)
      .eraseToAnyPublisher()
  }
}
