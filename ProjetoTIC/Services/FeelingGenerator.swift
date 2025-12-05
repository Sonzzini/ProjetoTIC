//
//  FeelingGenerator.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import Foundation
import FoundationModels

actor FeelingGenerator {
	
	/// Retorna true se a string for exatamente um único cluster que representa emoji
	private func isSingleEmoji(_ s: String) -> Bool {
		guard s.count == 1, let ch = s.first else { return false }
		return ch.unicodeScalars.contains { $0.properties.isEmoji }
	}
	
	/// Valida que há exatamente 3 strings e que cada uma é um único emoji
	private func validateThreeSingleEmojis(_ emojis: [String]) throws {
		guard emojis.count == 3 else {
			throw ValidationError.invalidEmojiCount(expected: 3, got: emojis.count)
		}
		for e in emojis {
			let trimmed = e.trimmingCharacters(in: .whitespacesAndNewlines)
			guard !trimmed.isEmpty else { throw ValidationError.containsNonEmoji }
			guard isSingleEmoji(trimmed) else { throw ValidationError.notSingleEmoji }
		}
	}

	private let session: LanguageModelSession
	
	init() {
		self.session = LanguageModelSession(
			instructions: """
			Você analisa textos de diário em português e devolve exatamente 3 emojis que representem o sentimento geral do texto.
			Regras:
			- Cada item deve ser um único emoji (um único caractere composto), sem palavras.
			- Separe os 3 emojis por espaço ou por quebras de linha.
			- Não inclua explicações, apenas os 3 emojis.
			"""
		)
	}
	
	func emojis(for text: String) async throws -> [String] {
		let prompt = """
		Texto do diário:
		\"\(text)\"
		"""
		
		let maxRetries = 3
		var lastError: Error?
		
		for _ in 0..<maxRetries {
			let response = try await session.respond(
				to: prompt,
				generating: EmojiFeelingResult.self
			)
			let emojis = response.content.emojis.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
			do {
				try validateThreeSingleEmojis(emojis)
				return emojis
			} catch {
				lastError = error
				continue
			}
		}
		
		throw lastError ?? ValidationError.exceededRetries
	}
	
	/// Erros de validação e geração
	enum ValidationError: Error, LocalizedError {
		case invalidEmojiCount(expected: Int, got: Int)
		case containsNonEmoji
		case notSingleEmoji
		case exceededRetries
		
		var errorDescription: String? {
			switch self {
			case let .invalidEmojiCount(expected, got):
				return "Esperado exatamente \(expected) emojis, mas recebi \(got)."
			case .containsNonEmoji:
				return "A resposta contém caracteres que não são emojis."
			case .notSingleEmoji:
				return "Cada item precisa ser um único emoji (um cluster)."
			case .exceededRetries:
				return "Não foi possível obter 3 emojis válidos após múltiplas tentativas."
			}
		}
	}
}

