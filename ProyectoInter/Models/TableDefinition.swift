//
//  TableDefinition.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

struct TableDefinition: Codable, Identifiable {
		let id = UUID()
		let tableName: String
		let columns: [String]
}
