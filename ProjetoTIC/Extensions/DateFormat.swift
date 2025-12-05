//
//  DateFormat.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 05/12/25.
//

import Foundation


extension DateFormatter {
	
	static func extendedDateFormat(from date: Date) -> String {
		let formatter = DateFormatter()
		formatter.locale = Locale(identifier: "pt_BR")
		formatter.dateFormat = "EEEE, d 'de' MMMM"
		let text = formatter.string(from: date)
		return text.prefix(1).uppercased() + text.dropFirst()
	}
	
	static func standardDateFormat(from date: Date) -> String {
		let formatter = DateFormatter()
		formatter.dateFormat = "dd/MM/yyyy"
		return formatter.string(from: date)
	}
	
}
