//
//  CryptoViewModel.swift
//  EcoCrypto
//
//  Created by WMELO on 28/03/26.
//

import Foundation
import Combine

@MainActor
class CryptoViewModel: ObservableObject {
    
    @Published var cryptos: [Crypto] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let service = CryptoService()
    
        func loadCryptos() async{
            isLoading = true
        
        do{
            cryptos = try await service.fetchCryptos()
        } catch{
            errorMessage = "Erro ao carregar Criptomoedas"
        }
            isLoading = false
    }
    
}
    