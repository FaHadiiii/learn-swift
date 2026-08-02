//
//  AppTheme.swift
//  LearnSwift
//
//  Clean Architecture / Design System - Central Theme Manager
//  Equivalent to ThemeData / ColorScheme / Assets in Flutter.
//

import SwiftUI

/// Central design system theme exposing type-safe color tokens loaded from `Assets.xcassets`.
enum AppTheme {
    // MARK: - Brand Colors (Loaded from Assets.xcassets)
    static let brandPrimary = Color("BrandPrimary")
    static let ratingStar = Color("RatingStar")
    static let cardBackground = Color(uiColor: .secondarySystemGroupedBackground)

    // MARK: - Gradients
    static let brandHeaderGradient = LinearGradient(
        colors: [brandPrimary, brandPrimary.opacity(0.75)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    // MARK: - Radius Tokens
    enum CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
    }
}

// Extension to make colors conveniently accessible directly as `Color.appBrandPrimary`
extension Color {
    static var appBrandPrimary: Color { AppTheme.brandPrimary }
    static var appRatingStar: Color { AppTheme.ratingStar }
    static var appCardBackground: Color { AppTheme.cardBackground }
}
