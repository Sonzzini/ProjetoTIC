//
//  PreviewProcessInfo.swift
//  ProjetoTIC
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 05/12/25.
//

import Foundation


extension ProcessInfo {
	 static var isPreview: Bool {
		  self.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
	 }
}
