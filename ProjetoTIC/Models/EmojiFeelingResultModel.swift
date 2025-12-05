//
//  EmojiFeelingResultModel.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 04/12/25.
//

import Foundation
import FoundationModels

@Generable
struct EmojiFeelingResult {
	@Guide(
		description: "Três emojis representando o sentimento principal do texto. Apenas um emoji por item.", .count(3)
	)
	var emojis: [String]
}
