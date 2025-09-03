//
//  CoinGeckoService.swift
//  MCrypto
//
//  Created by Nilesh Mahajan on 28/08/25.
//

import Foundation
import Combine

protocol CoinGeckoServiceProtocol {
  func fetchMarkets(vsCurrency: String, perPage: Int, page: Int) -> AnyPublisher<[Coin], NetworkError>
  func coinDetails(id: String) -> AnyPublisher<CoinDetails, NetworkError> 
}
