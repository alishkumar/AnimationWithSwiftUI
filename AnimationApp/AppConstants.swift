//
//  AppConstants.swift
//  AnimationApp
//
//  Created by Alish Kumar on 22/05/26.
//

import SwiftUI


struct AppConstants {
    /// Three sample cards with realistic-looking (fake) card numbers, balances, and palettes.
    static var cards = [
        Card(id: 0, cardNumber: "5163 0023 0023 8165", cardHolderName: "Alish Kumar", security: "654", balance: "64290.21", validity: "09/26", cardPalatte: palattes[0], cardType: .debit),
        Card(id: 2, cardNumber: "5174 0833 0006 0007", cardHolderName: "Alish Kumar", security: "798", balance: "8924.22", validity: "12/28", cardPalatte: palattes[1], cardType: .debit),
        Card(id: 3, cardNumber: "2130 2003 2004 1111", cardHolderName: "Alish Kumar", security: "123", balance: "3229.83", validity: "08/30", cardPalatte: palattes[2], cardType: .credit),
    ]
    
    /// Three gradient color pairs used as card background palettes (pink-blue, teal-navy, pink-yellow).
    static var palattes: [CardPalatte] = [
        CardPalatte(colorOne: Color(hex: "fbffeb"), colorTwo: Color(hex: "a6c1ee")),
        CardPalatte(colorOne: Color(hex: "43bda2"), colorTwo: Color(hex: "185a9d")),
        CardPalatte(colorOne: Color(hex: "aced9a"), colorTwo: Color(hex: "fee140"))
    ]
}
