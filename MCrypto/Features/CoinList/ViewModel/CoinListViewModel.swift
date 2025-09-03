//
//  CoinListViewModel.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
import Combine

@MainActor
final class CoinListViewModel: ObservableObject {
  @Published var coins:[Coin] = []
  @Published var isLoading: Bool = false
  @Published var errorMessage: String?
  @Published var alertItem: AlertItem?
  
  private let fetchCoinUsecase: FetchCoinUsecaseProtocol
  private var cancellables = Set<AnyCancellable>()
  
  init(fetchCoinUsecase: FetchCoinUsecaseProtocol) {
    self.fetchCoinUsecase = fetchCoinUsecase
  }
  
  func loadCoins() {
    isLoading = true
    alertItem = nil
    
    fetchCoinUsecase.execute()
      .sink { [weak self] completion in
        guard let self = self else { return }
        self.isLoading = false
        if case .failure(let error) = completion {
          self.alertItem = AlertItem(message: error.localizedDescription)
        }
      } receiveValue: { [weak self] coins in
        self?.coins = coins
      }
      .store(in: &cancellables)
  }
}
