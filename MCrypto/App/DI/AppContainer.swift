//
//  AppContainer.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation

final class AppContainer {
  private init() {
    
  }
  static let shared = AppContainer()
  func fetchCoinsUseCase() -> FetchCoinUsecaseProtocol {
    let client = APIServiceClient(session: .shared)
    let service = CoinGeckoListService(networkClient: client)
    return FetchCoinUsecase(service: service)
  }
  
  func fetchCoinDetailsUseCase() -> FetchCoinDetailsUsecaseProtocol {
    let client = APIServiceClient(session: .shared)
    let service = CoinGeckoListService(networkClient: client)
    return FetchCoinDetailsUsecase(service: service)
  }
}
