//
//  CryptoService.swift
//  EcoCrypto
//
//  Created by WMELO on 28/03/26.
//

import Foundation

class CryptoService {
    
    func fetchCryptos() async throws -> [Crypto] {
        
        let url = URL(string: "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=20&page=1&price_change_percentage=24h,1y" )!
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let cryptos = try JSONDecoder().decode([Crypto].self, from: data)
        
        return cryptos
    }
}
