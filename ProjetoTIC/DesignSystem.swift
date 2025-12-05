//
//  DesignSystem.swift
//  ProjetoTIC
//
//  Centralized design tokens to standardize typography, spacing,
//  colors and corner radii across the app.
//

import SwiftUI

// MARK: - Namespace for Design Tokens
public enum Design { }

// MARK: - Typography
public extension Design {
	enum Typography {
		// Font sizes
		public static let huge: SwiftUI.Font = .system(size: 44, weight: .bold, design: .default)
		public static let display: SwiftUI.Font = .system(size: 34, weight: .bold, design: .default)
		public static let largeTitle: SwiftUI.Font = .system(size: 28, weight: .bold, design: .default)
		public static let title: SwiftUI.Font = .system(size: 22, weight: .semibold, design: .default)
		public static let headline: SwiftUI.Font = .system(size: 17, weight: .semibold, design: .default)
		public static let body: SwiftUI.Font = .system(size: 17, weight: .regular, design: .default)
		public static let callout: SwiftUI.Font = .system(size: 16, weight: .regular, design: .default)
		public static let subheadline: SwiftUI.Font = .system(size: 15, weight: .regular, design: .default)
		public static let footnote: SwiftUI.Font = .system(size: 13, weight: .regular, design: .default)
		public static let caption: SwiftUI.Font = .system(size: 12, weight: .regular, design: .default)
	}
}

// MARK: - Spacing (Edge Insets / Padding)
public extension Design {
	enum Spacing {
		/// 4 pt — muito pequeno
		public static let xxs: CGFloat = 4
		/// 8 pt — pequeno
		public static let xs: CGFloat = 8
		/// 12 pt — pequeno/médio
		public static let sm: CGFloat = 12
		/// 16 pt — médio (recomendado para padding padrão)
		public static let md: CGFloat = 16
		/// 20 pt — médio/grande
		public static let lg: CGFloat = 20
		/// 24 pt — grande
		public static let xl: CGFloat = 24
		/// 32 pt — extra grande
		public static let xxl: CGFloat = 32
	}
}

// MARK: - Corner Radius
public extension Design {
	enum Radius {
		public static let small: CGFloat = 8
		public static let medium: CGFloat = 12
		public static let large: CGFloat = 16
		public static let pill: CGFloat = 999
	}
}

// MARK: - Colors
public extension Design {
	enum Colors {
		// Semantic palette — prefer semantic names over raw values
		public static let background = Color("BackgroundColor", bundle: .main) // fallback handled below
		public static let secondaryBackground = Color("SecondaryBackgroundColor", bundle: .main)
		public static let primaryText = Color("PrimaryText", bundle: .main)
		public static let secondaryText = Color("SecondaryText", bundle: .main)
		public static let accent = Color("AccentColor", bundle: .main)
		public static let separator = Color("Separator", bundle: .main)
		public static let surface = Color("Surface", bundle: .main)
	}
}

// MARK: - Fallbacks for colors if asset catalog keys are missing
public extension Color {
	static var dsBackground: Color { Color(uiColor: .systemBackground) }
	static var dsSurface: Color { Color(uiColor: .secondarySystemBackground) }
	static var dsSeparator: Color { Color(uiColor: .separator) }
	static var dsPrimaryText: Color { Color.primary }
	static var dsSecondaryText: Color { Color.secondary }
}

// MARK: - Convenience Extensions for View usage
public extension View {
	/// Applies standard horizontal padding
	func standardHPadding() -> some View { self.padding(.horizontal, Design.Spacing.md) }
	/// Applies standard vertical padding
	func standardVPadding() -> some View { self.padding(.vertical, Design.Spacing.md) }
	/// Applies standard padding on all edges
	func standardPadding() -> some View { self.padding(Design.Spacing.md) }
	/// Applies standard padding on bottom edges
	func standardBottomPadding() -> some View { self.padding(.bottom, Design.Spacing.md) }
	/// Applies standard padding on top edges
	func standardTopPadding() -> some View { self.padding(.top, Design.Spacing.md) }
}

// MARK: - Example
/*
 Text("Título")
 .font(Design.Typography.title)
 .foregroundStyle(Design.Colors.primaryText)
 .padding(Design.Spacing.md)
 
 RoundedRectangle(cornerRadius: Design.Radius.medium)
 .fill(Design.Colors.surface)
 */
