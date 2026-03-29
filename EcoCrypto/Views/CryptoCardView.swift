//
//  CryptoCardView.swift
//  EcoCrypto
//
//  Created by WMELO on 29/03/26.
//

import Foundation
import SwiftUI

struct CryptoCardView: View {
    let crypto: Crypto
    
    var body: some View {
        VStack(spacing: 0) {
            
            VStack(spacing: 8){
                AsyncImage(url: URL(string: crypto.image)) {
                    phase in
                    if case .success(let image) = phase {
                        image.resizable()
                            .scaledToFit()
                    } else {
                        Circle().fill(Color.green.opacity(0.3))
                    }
                }
                
                .frame(width: 64, height: 64)
                .clipShape(Circle())
                
                Text(crypto.name)
                    .font(.title).bold()
                    .foregroundColor(.secondary)
                
                Text("$\(crypto.currentPrice, specifier: "%.2f")")
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
            .padding(.bottom, 24)
            
            VStack(alignment: .leading, spacing: 20) {
                
                HStack{
                    VStack(alignment: .leading, spacing: 4){
                        Text("24H CHANGE")
                            .font(.caption).bold()
                            .foregroundColor(.secondary)
                        HStack(spacing: 4){
                            Image(systemName: crypto.priceChangePercentage24h >= 0 ? "arrow.up.right" :"arrow.down.right")
                                .foregroundColor(crypto.priceChangePercentage24h>=0 ? .green : .red)
                            
                            Text("\(crypto.priceChangePercentage24h, specifier: "%.2f")%")
                                .font(.title3).bold()
                                .foregroundColor(crypto.priceChangePercentage24h >= 0 ? .green : .red)
                        }
                    }
                    
                    Spacer()
                    if let high = crypto.high24h, let low = crypto.low24h{
                        
                        VStack(alignment: .trailing, spacing: 4){
                            Text("RANGE")
                                .font(.caption).bold()
                                .foregroundColor(.secondary)
                            
                            Text("$\(low, specifier: "%.0f") - $\(high, specifier: "%.0f")")
                            
                        }
                    }
                }
                
                Divider()
                
                VStack(alignment: .leading, spacing: 8){
                    Text("1Y PERFORMANCE")
                        .font(.caption).bold()
                        .foregroundColor(.secondary)
                    if let perf = crypto.priceChangePercent1yInCurrency {
                        HStack(alignment: .bottom, spacing: 6){
                            Text("\(perf >= 0 ? "+" : "")\(perf, specifier: "%.0f")%")
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(Color(red: 0.4, green: 0.2, blue: 0.9))
                            Text("Growth Year")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .padding(.bottom, 6)
                        }
                    }
                }
                
                Button(action: {}){
                    
                    Text("View Portfolio")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0.4, green: 0.3, blue: 0.9))
                        .cornerRadius(16)
                }
                
        
            }
            
            .padding(24)
            .background(Color.white)
            .cornerRadius(24)
            .shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 4)
            
        }
        
        .padding(.horizontal)
        
        
    }
       
}

#Preview {
    CryptoCardView(crypto: Crypto(
        id: "bitcoin",
        symbol: "btc",
        name: "Bitcoin",
        image: "https://assets.coingecko.com/coins/images/1/large/bitcoin.png",
        currentPrice: 65000.00,
        high24h: 66000.00,
        low24h: 64000.00,
        priceChangePercentage24h: 4.28,
        priceChangePercent1yInCurrency: 114.0
    ))
}
