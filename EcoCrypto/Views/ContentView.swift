//
//  ContentView.swift
//  EcoCrypto
//
//  Created by WMELO on 28/03/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject var viewModel = CryptoViewModel()
    
    var body: some View{
        NavigationView{
            Group{
                if viewModel.isLoading {
                    ProgressView("Carregando...")
                } else if let error = viewModel.errorMessage{
                    Text(error)
                        .foregroundColor(.red)
                } else{
                    List(viewModel.cryptos) { crypto in
                        CryptoCardView(crypto: crypto)
                    }
                }
            }
            .navigationTitle("EcoCrypto")
        }
        .task {
            await viewModel.loadCryptos()
        }
    }
}

