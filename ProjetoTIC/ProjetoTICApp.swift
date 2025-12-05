//
//  ProjetoTICApp.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import SwiftUI
import SwiftData

@main
struct ProjetoTICApp: App {
	private let container: ModelContainer
	
	init() {
		let schema = Schema([Entry.self])
		self.container = try! ModelContainer(for: schema)
	}
	
	var body: some Scene {
		WindowGroup {
			HomeView(modelContext: container.mainContext)
		}
	}
}
