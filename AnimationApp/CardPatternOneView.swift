//
//  CardPatternOneView.swift
//  AnimationApp
//
//  Created by Alish Kumar on 22/05/26.
//
import SwiftUI

struct CardPatternOneView: Shape {

    /// Constructs the single closed bezier curve relative to the center of `rect`.
    func path(in rect: CGRect) -> Path {
        let cX: CGFloat = rect.midX
        let cY: CGFloat = rect.midY

        var path = Path()
        path.move(to: CGPoint(x: cX - 140, y: cY))
        path.addCurve(to: CGPoint(x: cX + 160, y: cY + 150), control1: CGPoint(x: cX + 10, y: cY - 150), control2: CGPoint(x: cX + 150, y: cY))
        path.closeSubpath()
        return path
    }
}

#Preview {
    CardPatternOneView()
}
