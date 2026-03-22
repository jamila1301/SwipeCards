//
//  CardStackView.swift
//  SwipeCards
//
//  Created by Jamila Mahammadli on 22.03.26.
//

import SwiftUI

struct CardStackView: View {
    
    @StateObject private var viewModel = CardStackViewModel()
    
    var body: some View {
        VStack(spacing: 40) {
            ZStack {
                Text(viewModel.cards.last?.description ?? "")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                    .padding(.horizontal)
                    .offset(y: 180)
                    .zIndex(0)
                ForEach(viewModel.cards.indices, id: \.self) { index in
                    GradientCardView(card: viewModel.cards[index])
                        .offset(y: -CGFloat(viewModel.cards.count - index) * 10)
                        .scaleEffect(1 - CGFloat(viewModel.cards.count - index) * 0.03)
                        .offset(index == viewModel.cards.count - 1 ? viewModel.dragOffset : .zero)
                        .gesture(index == viewModel.cards.count - 1 ? dragGesture : nil)
                        .animation(.spring(), value: viewModel.dragOffset)
                        .zIndex(Double(index) + 1)
                }
            }
            .padding(.top, 50)
            Spacer()
        }
        .padding()
    }
    
    var dragGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                viewModel.onDragChanged(value: value)
            }
            .onEnded { value in
                withAnimation {
                    viewModel.onDragEnded(value: value)
                }
            }
    }
}

#Preview {
    CardStackView()
}
