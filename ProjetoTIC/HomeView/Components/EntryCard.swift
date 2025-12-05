//
//  EntryCard.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import SwiftUI

struct EntryCard: View {
	
	let entry: Entry
	
	var body: some View {
		VStack(alignment: .leading) {
			HStack {
				Spacer()
				ForEach(entry.feelings, id: \.self) { feeling in
					Spacer()
					Text(feeling)
						.font(Design.Typography.huge)
					Spacer()
				}
				Spacer()
			}
			Text(DateFormatter.standardDateFormat(from: entry.date))
				.font(Design.Typography.callout)
				.foregroundStyle(Design.Colors.secondaryText)
		}
	}
}

#Preview {
	EntryCard(entry: Entry(date: .now, feelings: ["🦊", "🐯", "🐱"], text: "Estou muito feliz!"))
}
