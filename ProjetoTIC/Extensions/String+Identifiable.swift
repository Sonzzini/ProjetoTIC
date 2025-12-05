//
//  String+Identifiable.swift
//  ProjetoTIC
//
//  Created by AI Assistant on 05/12/25.
//

import Foundation

extension String: @retroactive Identifiable {
    public var id: String { self }
}
