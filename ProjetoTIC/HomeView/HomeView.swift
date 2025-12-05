//
//  HomeView.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import SwiftUI
import SwiftData

struct HomeView: View {
	
	@StateObject var homeViewModel: HomeViewModel
	
	init(modelContext: ModelContext) {
		let service = EntryDataService(context: modelContext)
		_homeViewModel = StateObject(wrappedValue: HomeViewModel(entryService: service))
	}
	
	var body: some View {
		NavigationStack {
			ScrollView {
				
				navigationBar
				
				VStack {
					
					Text("Como você está hoje?")
						.font(Design.Typography.largeTitle)
						.foregroundStyle(Design.Colors.primaryText)
					
					TextField("Descreva seu sentimento...", text: $homeViewModel.feelingDescription)
					
					registerFeelingButton
						.standardTopPadding()
					
					Divider()
						.standardPadding()
					
					Text("Últimas entradas")
						.font(Design.Typography.title)
						.foregroundStyle(Design.Colors.primaryText)
					
					if homeViewModel.entries.isEmpty {
						Text("Nenhum registro feito ainda.")
							.font(Design.Typography.callout)
							.foregroundStyle(Design.Colors.secondaryText)
							.standardPadding()
					} else {
						ForEach(homeViewModel.entries) { entry in
							
							NavigationLink {
								EntryDetailView(homeViewModel: homeViewModel, entry: entry)
							} label: {
								EntryCard(entry: entry)
									.standardPadding()
									.background(
										RoundedRectangle(cornerRadius: Design.Radius.large)
											.fill(.white)
											.shadow(radius: 2)
									)
							}
								
						}
					}
				}
				.standardPadding()
				.background(
					RoundedRectangle(cornerRadius: Design.Radius.large)
						.fill(Design.Colors.secondaryBackground)
				)
				.standardPadding()
				
				
				
			}
			.background(Design.Colors.background)
			.alert("Erro", isPresented: .constant(homeViewModel.errorMessage != nil), presenting: homeViewModel.errorMessage) { _ in
				Button("OK") {
					homeViewModel.errorMessage = nil
				}
			} message: { errorMessage in
				Text(errorMessage)
			}
		}
		.refreshable {
			Task {
				await homeViewModel.loadEntries()
			}
		}
	}
}

#Preview {
	// In-memory SwiftData container for previews
	do {
		let schema = Schema([Entry.self])
		let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
		let container = try ModelContainer(for: schema, configurations: configuration)
		return HomeView(modelContext: container.mainContext).modelContainer(container)
	} catch {
		// Fallback preview in case container creation fails
		return Text("Preview failed: \(error.localizedDescription)")
	}
}



extension HomeView {
	
	private var navigationBar: some View {
		VStack {
			navigationTitle
			navigationSubtitle
		}
		.padding(.top, 50)
	}
	
	private var navigationTitle: some View {
		HStack {
			Text("Hoje")
				.font(Design.Typography.display)
				.foregroundStyle(Design.Colors.primaryText)
			Spacer()
		}
		.standardHPadding()
	}
	
	private var navigationSubtitle: some View {
		HStack {
			Text(homeViewModel.getFullDate())
				.font(Design.Typography.subheadline)
				.foregroundStyle(Design.Colors.secondaryText)
			Spacer()
		}
		.standardHPadding()
	}
	
	private var registerFeelingButton: some View {
		Button {
			Task {
				await homeViewModel.registerFeeling()
			}
		} label: {
			if homeViewModel.isLoading {
				ProgressView()
					.tint(.white)
					.frame(maxWidth: .infinity)
					.padding(.vertical, Design.Spacing.sm)
					.background(
						RoundedRectangle(cornerRadius: Design.Radius.medium)
							.fill(Color.accentColor)
					)
			} else {
				Text("Registrar")
					.font(Design.Typography.headline)
					.foregroundStyle(.white)
					.frame(maxWidth: .infinity)
					.padding(.vertical, Design.Spacing.sm)
					.background(
						RoundedRectangle(cornerRadius: Design.Radius.medium)
							.fill(Color.accentColor)
					)
			}
		}
	}
	
}
