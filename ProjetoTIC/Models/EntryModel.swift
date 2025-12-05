//
//  EntryModel.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import Foundation
import SwiftData

@Model
final class Entry: Identifiable {
	var id: UUID
	var date: Date
	var feelings: [String]
	var text: String
	
	init(id: UUID = UUID(),
		  date: Date = .now,
		  feelings: [String] = [],
		  text: String)
	{
		self.id = id
		self.date = date
		self.feelings = feelings
		self.text = text
	}
}

