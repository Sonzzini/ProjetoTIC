//
//  EmailService.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 05/12/25.
//

import Foundation
import MessageUI


class EmailService: NSObject, MFMailComposeViewControllerDelegate {
    // Cria um composer de email para feedback. Retorne-o para que o chamador possa apresentá-lo.
    func makeFeedbackEmailComposer(emoji: String, text: String) -> MFMailComposeViewController? {
        // Verifica se o dispositivo pode enviar email
        guard MFMailComposeViewController.canSendMail() else {
            return nil
        }
        let composer = MFMailComposeViewController()
        composer.mailComposeDelegate = self
        composer.setSubject("Feedback do gerador de emojis do diário")

        // Monte o corpo do email com os dois textos recebidos
        let body = "\(emoji)\n\n\(text)"
        composer.setMessageBody(body, isHTML: false)
        return composer
    }

    // Delegate para dispensar o composer após enviar/cancelar
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true)
    }
}

