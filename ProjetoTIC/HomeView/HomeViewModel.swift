//
//  HomeViewModel.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import Foundation
import Combine

class HomeViewModel: ObservableObject {
	
	@Published var entries: [Entry] = []
	@Published var feelingDescription: String = ""
	@Published var isLoading: Bool = false
	@Published var errorMessage: String? = nil
	
	private let generator: FeelingGenerator
	private let entryService: EntryDataService
	
	init(
		generator: FeelingGenerator = FeelingGenerator(),
		entryService: EntryDataService
	) {
		self.generator = generator
		self.entryService = entryService
		
		Task {
			await loadEntries()
		}
	}
	
	/// Retorna a data atual por extenso em português, no formato "EEEE, d 'de' MMMM".
	///
	/// - Locale: `pt_BR` para nomes de dias e meses em português.
	/// - Formatação: usa `DateFormatter` com `dateFormat = "EEEE, d 'de' MMMM"`.
	/// - Observação: a primeira letra é capitalizada para exibir o dia com inicial maiúscula.
	///
	/// Exemplo de saída:
	/// ```
	/// Quinta-feira, 4 de dezembro
	/// ```
	func getFullDate() -> String {
		return DateFormatter.extendedDateFormat(from: .now)
	}
	
	
	func registerFeeling() async {
		
		guard !ProcessInfo.isPreview else { self.errorMessage = "FoundationModels não está disponível em preview. :(" ; return }
		
		let trimmed = feelingDescription.trimmingCharacters(in: .whitespacesAndNewlines)
		
		guard !trimmed.isEmpty else {
			errorMessage = "Escreva algo antes de registrar o seu dia."
			return
		}
		
		errorMessage = nil
		isLoading = true
		
		do {
			// 1) FoundationModels gera os emojis
			let emojis = try await generator.emojis(for: feelingDescription)
			
			// 2) Cria Entry via serviço SwiftData
			let result = await entryService.createEntry(
				text: trimmed,
				feelings: emojis
			)
			
			switch result {
			case .success(let entry):
				entries.insert(entry, at: 0)
			case .failure(let error):
				self.errorMessage = "Erro ao salvar entrada: \(error.localizedDescription)"
			}
		} catch {
			errorMessage = "Erro ao gerar sentimento: \(error)"
			print("Feeling error: \(error)")
		}
		
		isLoading = false
		feelingDescription = ""
	}
	
	func loadEntries() async {
		self.isLoading = true
		self.errorMessage = nil
		
		let result = await entryService.loadAllEntries()
		switch result {
		case .success(let fetched):
			DispatchQueue.main.async { [weak self] in
				self?.entries = fetched
				self?.isLoading = false
			}
		case .failure(let error):
			DispatchQueue.main.async { [weak self] in
				self?.errorMessage = "Erro ao carregar entradas: \(error.localizedDescription)"
				self?.isLoading = false
			}
		}
		
		
	}
	
	func delete(_ entry: Entry) async {
		self.isLoading = true
		self.errorMessage = nil
		
		let result = await entryService.deleteEntry(entry)
		
		switch result {
		case .success(let id):
			DispatchQueue.main.async { [weak self] in
				self?.entries.removeAll(where: { $0.id == id })
			}
		case .failure(let error):
			self.errorMessage = "Erro ao deletar registro: \(error.localizedDescription)"
		}
			
		
		self.isLoading = false
	}
	
}




