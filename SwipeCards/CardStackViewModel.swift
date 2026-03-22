//
//  CardStackViewModel.swift
//  SwipeCards
//
//  Created by Jamila Mahammadli on 22.03.26.
//

import SwiftUI
import Combine

final class CardStackViewModel: ObservableObject {
    
    @Published var cards: [CardModel] = [
        
        CardModel(
            colors: [.green, .yellow],
            balance: "$5,300",
            cardNumber: "**** 2290",
            expiry: "08/26",
            brandImage: .discover,
            description: "Discover – Credit card"
        ),
        
        CardModel(
            colors: [.indigo, .cyan],
            balance: "$3,780",
            cardNumber: "**** 4402",
            expiry: "09/28",
            brandImage: .amex,
            description: "American Express – Credit card"
        ),
        
        CardModel(
            colors: [.indigo, .purple],
            balance: "$21,000",
            cardNumber: "**** 6671",
            expiry: "01/27",
            brandImage: .unionPay,
            description: "UnionPay – Payment card"
        ),
        
        CardModel(
            colors: [.pink, .orange],
            balance: "$8,920",
            cardNumber: "**** 9843",
            expiry: "11/29",
            brandImage: .mastercard,
            description: "Mastercard – Payment card"
        ),
        
        CardModel(
            colors: [.blue, .cyan],
            balance: "$12,450",
            cardNumber: "**** 4587",
            expiry: "12/26",
            brandImage: .visa,
            description: "Visa – Credit/Debit card"
        )
    ]
    
    @Published var dragOffset: CGSize = .zero
    
    func onDragChanged(value: DragGesture.Value) {
        dragOffset = value.translation
    }
    
    func onDragEnded(value: DragGesture.Value) {
        if abs(value.translation.width) > 120 ||
            abs(value.translation.height) > 120 {
            let last = cards.removeLast()
            cards.insert(last, at: 0)
        }
        dragOffset = .zero
    }
}
