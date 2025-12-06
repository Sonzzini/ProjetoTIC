//
//  HelpfulnessView.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 05/12/25.
//

import SwiftUI

struct HelpfulnessView: View {
	
	@ObservedObject var helpfulnessViewModel: HelpfulnessViewModel
	
	@State private var likeButtonIsSelected: Bool = false
	@State private var dislikeButtonIsSelected: Bool = false
	
	@Environment(\.dismiss) private var dismiss
	
	@State private var triedToSendEmail: Bool = false
	
	var body: some View {
		VStack(spacing: Design.Spacing.md) {
			Text("Me envie um email!")
				.font(Design.Typography.title)
				.foregroundStyle(Design.Colors.primaryText)
			
			HStack {
				Spacer()
				Button {
					helpfulnessViewModel.isLiked = true
					withAnimation {
						likeButtonIsSelected = true
						dislikeButtonIsSelected = false
					}
				} label: {
					Text("👍")
						.font(Design.Typography.huge)
						.padding(20)
						.background(
							likeButtonBackground
						)
				}
				Spacer()
				Button {
					helpfulnessViewModel.isLiked = false
					withAnimation {
						likeButtonIsSelected = false
						dislikeButtonIsSelected = true
					}
				} label: {
					Text("👎")
						.font(Design.Typography.huge)
						.padding(20)
						.background(
							dislikeButtonBackground
						)
				}
				Spacer()
			}
			
			Text(likeButtonIsSelected ? "🥳" : dislikeButtonIsSelected ? "😳" : "")
				.font(Design.Typography.huge)
			
			TextField("Mensagem (Opcional)", text: $helpfulnessViewModel.text)
				.standardPadding()
				.background(
					RoundedRectangle(cornerRadius: Design.Radius.medium)
						.fill(
							Design.Colors.secondaryBackground
						)
				)
				.standardBottomPadding()
				
			
			Button {
				print("Infelizmente, o emailService não foi finalizado. Agradeço pela compreensão!")
				triedToSendEmail = true
			} label: {
				Text(triedToSendEmail ? "Infelizmente, o emailService não foi finalizado. Agradeço pela compreensão!" : "Enviar")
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
		.standardHPadding()
		
	}
}

#Preview {
	HelpfulnessView(helpfulnessViewModel: HelpfulnessViewModel())
}


extension HelpfulnessView {
	
	private var likeButtonBackground: some View {
		RoundedRectangle(cornerRadius: Design.Radius.medium)
			.fill(
				helpfulnessViewModel.isLiked ? Design.Colors.accent : Design.Colors.secondaryBackground
			)
	}
	
	private var dislikeButtonBackground: some View {
		RoundedRectangle(cornerRadius: Design.Radius.medium)
			.fill(
				!helpfulnessViewModel.isLiked ? Design.Colors.accent : Design.Colors.secondaryBackground
			)
	}
	
}
