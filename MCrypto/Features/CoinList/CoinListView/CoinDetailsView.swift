//
//  CoinDetailsView.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 29/08/25.
//

import SwiftUI

struct CoinDetailsView: View {
  
  @StateObject private var viewModel: CoinDetailsViewModel
  @Environment(\.dismiss) private var dismiss
  
  init(fetchCoinDetails: FetchCoinDetailsUsecaseProtocol, coin: Coin) {
    _viewModel = StateObject(wrappedValue: CoinDetailsViewModel(fetchCoinDetailsUsecase: fetchCoinDetails, coin: coin))
  }
  var body: some View {
    NavigationStack {
      VStack {
        HStack {
          Spacer().frame(width: 16.0)
          Button(action: { dismiss() }) {
            Image(systemName: "arrow.left")
              .foregroundColor(.blue)
              .font(.headline)
          }
          Text(viewModel.coin.name)
          Spacer()
        }
        VStack {
          if viewModel.isLoading {
            ProgressView("Loading... ")
            Spacer()
          } else if let detail = self.viewModel.coinDetails {
            ScrollView {
              VStack(spacing: 16.0) {
                if let imageUrl = detail.image?.large, let url = URL(string: imageUrl) {
                  AsyncImage(url: url) { image in
                    image.resizable().scaledToFit().frame(width: 100, height: 100)
                  } placeholder: {
                    ProgressView()
                  }
                }
                Text(detail.name)
                  .font(.title)
                  .fontWeight(.bold)
                if let price = detail.marketData?.currentPrice?["usd"] {
                  Text("Current Price: $\(price, specifier: "%.2f")")
                    .font(.headline)
                }
                
                if let desc = detail.description?.en {
                  Text(desc)
                    .font(.body)
                    .padding(.top, 8)
                }
              }.padding()
            }
          } else if let error = viewModel.errorMessage {
            Text("Error: \(error)").foregroundColor(.red)
          } else {
            Spacer()
          }
        }
      }
      
    }
    .alert(item: $viewModel.alertItem) { alert in
      Alert(title: Text("Error"), message: Text(alert.message), dismissButton: .default(Text("OK")))
    }
    .navigationBarBackButtonHidden()
    .onAppear() {
      viewModel.loadCoinDetails()
    }
  }
}

#Preview {
  // Mock 
  let coin = Coin(id: "bitcoin", symbol: "btc", name: "Bitcoin", image: "https://assets.coingecko.com/coins/images/1/large/bitcoin.png", currentPrice: 30000)
  let coinDetails = CoinDetails(id: "bitcoin", symbol: "btc", name: "Bitcoin", description: CoinDetails.Description(en: "Bitcoin Details"),image: CoinDetails.Image(large: "https://assets.coingecko.com/coins/images/1/large/bitcoin.png"), marketData: nil)
  let mockUseCase = MockFetchCoinDetailsUsecase(coinDetails: coinDetails)
  return CoinDetailsView(fetchCoinDetails: mockUseCase, coin: coin)
}
