//
//  EntryDataService.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import Foundation
import SwiftData

@MainActor
final class EntryDataService {
	private let context: ModelContext
	
	init(context: ModelContext) {
		self.context = context
	}
	
	func createEntry(text: String, feelings: [String]) async -> Result<Entry, Error> {
		let entry = Entry(
			date: .now,
			feelings: feelings,
			text: text
		)
		
		context.insert(entry)
		do {
			try context.save()
			return .success(entry)
		} catch {
			return .failure(error)
		}
	}
	
	func deleteEntry(_ entry: Entry) async -> Result<UUID, Error> {
		let idToReturn = entry.id
		do {
			context.delete(entry)
			try context.save()
			return .success(idToReturn)
		} catch {
			return .failure(error)
		}
	}
	
	func loadAllEntries() async -> Result<[Entry], Error> {
		do {
			let descriptor = FetchDescriptor<Entry>(
				sortBy: [
					SortDescriptor(\Entry.date, order: .reverse)
				]
			)
			
			let entries = try context.fetch(descriptor)
			return .success(entries)
		} catch {
			return .failure(error)
		}
	}
}
