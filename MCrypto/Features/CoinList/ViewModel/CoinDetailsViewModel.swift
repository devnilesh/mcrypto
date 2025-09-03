//
//  CoinDetailsViewModel.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 29/08/25.
//

import Foundation
import Combine

final class CoinDetailsViewModel: ObservableObject {
  
  @Published var coinDetails: CoinDetails?
  @Published var isLoading = false
  @Published var errorMessage: String?
  @Published var alertItem: AlertItem?
  
  private let fetchCoinDetailsUsecase: FetchCoinDetailsUsecaseProtocol
  private var cancellables = Set<AnyCancellable>()
  let coin: Coin
  
  init(fetchCoinDetailsUsecase: FetchCoinDetailsUsecaseProtocol, coin: Coin) {
    self.fetchCoinDetailsUsecase = fetchCoinDetailsUsecase
    self.coin = coin
  }
  
  func loadCoinDetails() {
    isLoading = true
    errorMessage = nil
    fetchCoinDetailsUsecase.execute(self.coin.id)
      .sink { [weak self] completion in
        guard let self = self else { return }
        self.isLoading = false
        if case .failure(let error) = completion {
          self.alertItem = AlertItem(message: error.localizedDescription)
        }
      } receiveValue: { [weak self] coinInfo in
        self?.coinDetails = coinInfo
      }
      .store(in: &cancellables)
  }
}
