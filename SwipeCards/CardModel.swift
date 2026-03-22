//
//  CardModel.swift
//  SwipeCards
//
//  Created by Jamila Mahammadli on 22.03.26.
//

import SwiftUI

struct CardModel: Identifiable {
    let id = UUID()
    let colors: [Color]
    let balance: String
    let cardNumber: String
    let expiry: String
    let brandImage: UIImage
    let description: String
}
