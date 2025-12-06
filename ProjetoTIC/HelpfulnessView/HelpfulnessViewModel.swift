//
//  HelpfulnessViewModel.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 05/12/25.
//

import Foundation
import Combine

class HelpfulnessViewModel: ObservableObject {
	
	@Published var helpfulnessSheetIsPresented: Bool = false
	@Published var isLiked: Bool = false
	@Published var text: String = ""
	
	@Published var isSending: Bool = false
	@Published var sendError: String? = nil
	@Published var sendSuccess: Bool = false
	
	private let emailService = EmailService()
	
	func sendFeedback() async {
		
		isSending = true
		sendError = nil
		sendSuccess = false
		
		do {
//			try await service.sendFeedback(
//				isHelpful: isHelpful,
//				message: message.isEmpty ? nil : message,
//				screen: screen
//			)
			sendSuccess = true
		} catch {
			sendError = "Não foi possível enviar o feedback. Tente novamente mais tarde."
		}
		
		isSending = false
	}
}
