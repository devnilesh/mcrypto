//
//  MCryptoApp.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import SwiftUI

@main
struct MCryptoApp: App {
  private let container = AppContainer.shared
  
  var body: some Scene {
    WindowGroup {
      // Initialize ViewModel on MainActor
      CoinListView(fetchCoinsUseCase: container.fetchCoinsUseCase())
    }
  }
}
