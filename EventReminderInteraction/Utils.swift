//
//  Utils.swift
//  EventReminderInteraction
//
//  Created by Sanguo Joseph Ledoux on 2/24/26.
//

import SwiftUI




extension ShapeStyle where Self == Color{
    static var background : Color {Color(uiColor: .systemGray6)}
    static var secondaryText : Color {Color.gray}
    static var primaryText : Color {Color.black.opacity(0.8)}
    static var stroke : Color {Color.gray.opacity(0.3)}
    static var iconGray : Color {Color.gray.opacity(0.7)}
}






struct ShakeEffect: GeometryEffect {
    var amount: CGFloat = 2
    var shakesPerUnit: CGFloat = 2
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        let translation = amount * sin(animatableData * .pi * shakesPerUnit)
        return ProjectionTransform(
            CGAffineTransform(translationX: translation, y: 0)
        )
    }
}
