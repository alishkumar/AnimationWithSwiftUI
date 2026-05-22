//
//  HapticManager.swift
//  AnimationApp
//
//  Created by Alish Kumar on 22/05/26.
//
import UIKit

struct HapticManager {

    enum NotificationFeedbackType {
        case success
        case info
        case failure
    }

    /// The intensity of impact feedback to play.
    enum ImpactFeedbackType {
        /// A subtle, light tap.
        case light
        /// A moderate tap.
        case medium
        /// A strong, pronounced tap.
        case heavy
    }

    // MARK:- functions

    func makeNotifiationFeedback(mode: NotificationFeedbackType) {
        let generator = UINotificationFeedbackGenerator()

        if (mode == .success) {
            generator.notificationOccurred(.success)
        } else if (mode == .failure) {
            generator.notificationOccurred(.error)
        } else {
            generator.notificationOccurred(.warning)
        }
    }

    /// Triggers a light selection-change haptic, suitable for picker or toggle interactions.
    func makeSelectionFeedback() {
        let generator = UISelectionFeedbackGenerator()
        generator.selectionChanged()
    }

    /// Triggers an impact haptic with the specified intensity.
    /// - Parameter mode: The weight of the impact feedback (light, medium, or heavy).
    func makeImpactFeedback(mode: ImpactFeedbackType) {
        var generator: UIImpactFeedbackGenerator
        if (mode == .light) {
            generator = UIImpactFeedbackGenerator(style: .light)
        } else if (mode == .medium) {
            generator = UIImpactFeedbackGenerator(style: .medium)
        } else {
            generator = UIImpactFeedbackGenerator(style: .heavy)
        }
        generator.prepare()
        generator.impactOccurred()
    }
}
