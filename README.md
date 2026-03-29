# EcoCrypto

iOS app para acompanhamento de criptomoedas em tempo real, consumindo a API pública do CoinGecko.

## Tecnologias
- Swift + SwiftUI
- Arquitetura MVVM
- CoinGecko API (REST)
- async/await
- URLSession

## Funcionalidades
- Lista de top 20 criptomoedas por market cap
- Preco atual em USD
- Variacao 24h com indicador verde/vermelho
- Range minimo e maximo do dia
- Performance anual (1Y)

## Arquitetura
```
EcoCrypto/
├── Models/          # Estruturas de dados
├── Services/        # Comunicacao com a API
├── ViewModels/      # Logica de negocio
└── Views/           # Interface do usuario
```

## Como rodar
1. Clone o repositorio
2. Abra EcoCrypto.xcodeproj no Xcode
3. Selecione um simulador iOS
4. CMD + R para rodar

## Autor
Welington Silva — Engenheiro de Software
