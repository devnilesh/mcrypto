//
//  CoinListView.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import SwiftUI

struct CoinListView: View {
  @StateObject private var viewModel: CoinListViewModel
  
  init(fetchCoinsUseCase: FetchCoinUsecaseProtocol) {
    _viewModel = StateObject(wrappedValue: CoinListViewModel(fetchCoinUsecase: fetchCoinsUseCase))
  }
  
  var body: some View {
    NavigationStack {
      List(viewModel.coins) { coin in
        NavigationLink {
          CoinDetailsView(fetchCoinDetails: AppContainer.shared.fetchCoinDetailsUseCase(), coin: coin)
        } label: {
          HStack {
            AsyncImage(url: URL(string: coin.image)) { image in
              image.resizable()
            } placeholder: {
              ProgressView()
            }
            .frame(width: 30.0, height: 30.0)
            .clipShape(Circle())
            
            VStack (alignment: .leading) {
              Text(coin.name)
                .font(.headline)
              Text(coin.symbol.uppercased())
                .font(.subheadline)
                .foregroundStyle(.gray)
            }
            Spacer()
            Text("$\(coin.currentPrice, specifier: "%.2f")")
                                    .bold()
          }
        }

      }
      .navigationTitle("Crypto Prices")
      .overlay {
        if viewModel.isLoading {
          ProgressView("Loading...")
        }
      }
      .toolbar {
          ToolbarItem(placement: .navigationBarTrailing) {
              Button(action: {
                  viewModel.loadCoins()
              }) {
                  Image(systemName: "arrow.clockwise")
              }
              .disabled(viewModel.isLoading) // optional: disable while loading
          }
      }
      .alert(item: $viewModel.alertItem) { alert in
        Alert(title: Text("Error"), message: Text(alert.message), dismissButton: .default(Text("OK")))
      }
    }
    .onAppear {
      viewModel.loadCoins()
    }
  }
}

#Preview {
  // Create mock coins
  let mockCoins = [
      Coin(id: "bitcoin", symbol: "btc", name: "Bitcoin", image: "https://assets.coingecko.com/coins/images/1/large/bitcoin.png", currentPrice: 30000),
      Coin(id: "ethereum", symbol: "eth", name: "Ethereum", image: "https://assets.coingecko.com/coins/images/279/large/ethereum.png", currentPrice: 2000)
  ]  
  // Mock UseCase
  let mockUseCase = MockFetchCoinUsecase(coins: mockCoins)
  return CoinListView(fetchCoinsUseCase: mockUseCase)
}
