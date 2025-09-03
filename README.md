# mcrypto
Ttracks real-time cryptocurrency prices using the CoinGecko public API. 

#Project Architecture
mcrypto/
├── Core/
│   ├── Networking/
│   │   ├── APIClient.swift
│   │   └── NetworkError.swift
│   ├── Utilities/
│   │   └── TimerPublisher.swift
│
├── Features/
│   ├── CoinList/
│   │   ├── View/CoinListView.swift
│   │   ├── ViewModel/CoinListViewModel.swift
│   │   └── UseCase/FetchCoinsUseCase.swift
│   └── CoinDetail/
│       ├── View/CoinDetailView.swift
│       ├── ViewModel/CoinDetailViewModel.swift
│       └── UseCase/FetchCoinDetailUseCase.swift
│
├── Models/
│   └── Coin.swift
│
├── Services/
│   └── CoinGeckoService.swift
│
└── App/
    ├── CryptoTimeTrackerApp.swift
    └── DI/ (Dependency Injection)
