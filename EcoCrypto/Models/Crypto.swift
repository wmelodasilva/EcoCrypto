//
//  Crypto.swift
//  EcoCrypto
//
//  Created by WMELO on 28/03/26.
//

import Foundation

struct Crypto: Identifiable, Codable {
    let id: String
    let symbol: String
    let name: String
    let currentPrice: Double
    let priceChangePercentage24h: Double
    let priceChangePercent1yInCurrency: Double?
    
    enum CodingKeys: String, CodingKey {
        case id
        case symbol
        case name
        case currentPrice = "current_price"
        case priceChangePercentage24h = "price_change_percentage_24h"
        case priceChangePercent1yInCurrency = "price_change_percentage_1y_in_currency"
    }
}
