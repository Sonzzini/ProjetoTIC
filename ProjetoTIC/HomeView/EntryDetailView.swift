//
//  EntryDetailView.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 05/12/25.
//

import SwiftUI
import SwiftData

struct EntryDetailView: View {
	
	@StateObject var helpfulnessViewModel = HelpfulnessViewModel()
	@ObservedObject var homeViewModel: HomeViewModel
	
	let entry: Entry
	
	@State private var showingDeleteAlert = false
	@Environment(\.dismiss) private var dismiss
	
	var body: some View {
		VStack {
			List {
				
				headline
				
				generatedEmojisSection
				
				originalTextSection
			}
			.scrollContentBackground(.hidden)
			
			Spacer()
			
			Button {
				helpfulnessViewModel.helpfulnessSheetIsPresented.toggle()
			} label: {
				Text("Os Emojis foram bons?")
					.foregroundStyle(.blue)
			}
		}
		.navigationTitle("Detalhes do Registro")
		.background(
			Design.Colors.background
		)
		.toolbar {
			requestDeleteToolbarButton
		}
		.alert("Excluir registro?", isPresented: $showingDeleteAlert) {
			Button("Cancelar", role: .cancel) { }
			Button("Excluir", role: .destructive) {
				Task {
					await homeViewModel.delete(entry)
					dismiss()
				}
			}
		} message: {
			Text("Esta ação não pode ser desfeita.")
		}
		.sheet(isPresented: $helpfulnessViewModel.helpfulnessSheetIsPresented) {
			HelpfulnessView(helpfulnessViewModel: helpfulnessViewModel)
				.presentationDetents([.medium])
				.presentationDragIndicator(.visible)
				.presentationBackground(
					Design.Colors.background
				)
		}
	}
}

#Preview {
	// Create an in-memory ModelContainer for previews
	let config = ModelConfiguration(isStoredInMemoryOnly: true)
	let container: ModelContainer
	do {
		container = try ModelContainer(for: Entry.self, configurations: config)
	} catch {
		fatalError("Erro ao criar ModelContainer para Preview: \(error)")
	}
	let context = ModelContext(container)
	
	let service = EntryDataService(context: context)
	let homeVM = HomeViewModel(entryService: service)
	
	let sampleEntry = Entry(date: .now, feelings: ["😋", "😌", "😃"], text: "Me sentindo ótimo hoje!")
	
	return EntryDetailView(homeViewModel: homeVM, entry: sampleEntry)
}


extension EntryDetailView {
	
	private var headline: some View {
		Text("Registro de \(DateFormatter.extendedDateFormat(from: entry.date))")
			.font(Design.Typography.body)
			.bold()
			.foregroundStyle(Design.Colors.primaryText)
	}
	
	private var generatedEmojisSection: some View {
		Section {
			HStack {
				ForEach(entry.feelings, id: \.self) { feeling in
					Spacer()
					Text(feeling)
						.font(Design.Typography.huge)
					Spacer()
				}
			}
		} header: {
			Text("Emojis Gerados")
				.font(Design.Typography.title)
				.foregroundStyle(Design.Colors.primaryText)
		}
	}
	
	private var originalTextSection: some View {
		Section {
			Text(entry.text)
				.foregroundStyle(Design.Colors.primaryText)
		} header: {
			Text("Texto Original Fornecido")
				.font(Design.Typography.title)
				.foregroundStyle(Design.Colors.primaryText)
		}
	}
	
	private var requestDeleteToolbarButton: some ToolbarContent {
		ToolbarItem(placement: .confirmationAction) {
			Button(role: .destructive) {
				showingDeleteAlert = true
			} label: {
				Image(systemName: "trash")
					.foregroundStyle(.red)
			}
		}
	}
}

