//
//  AnimationAppApp.swift
//  AnimationApp
//
//  Created by Alish Kumar on 22/05/26.
//

import SwiftUI

@main
struct AnimationAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(card: AppConstants.cards[0], UIState: UIStateModel())
        }
    }
}
