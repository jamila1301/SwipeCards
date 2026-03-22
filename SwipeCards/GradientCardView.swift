//
//  GradientCardView.swift
//  SwipeCards
//
//  Created by Jamila Mahammadli on 22.03.26.
//

import SwiftUI

struct GradientCardView: View {
    
    let card: CardModel
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: card.colors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            VStack {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Current balance")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text(card.balance)
                            .font(.title2)
                            .bold()
                            .foregroundColor(.white)
                    }
                    Spacer()
                    Image(uiImage: card.brandImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 55)
                }
                Spacer()
                HStack {
                    Text(card.cardNumber)
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                    Text(card.expiry)
                        .font(.headline)
                        .foregroundColor(.white)
                }
            }
            .padding(30)
        }
        .frame(height: 200)
        .shadow(radius: 5)
    }
}

#Preview {
    GradientCardView(card: CardModel(
        colors: [.pink, .orange],
        balance: "$8,920",
        cardNumber: "**** 9843",
        expiry: "11/29",
        brandImage: .mastercard,
        description: "Mastercard – Payment card"
    ))
    .padding()
}
