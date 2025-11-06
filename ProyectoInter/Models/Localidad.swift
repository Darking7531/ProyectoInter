//
//  Localidad.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

struct Localidad: Codable, Identifiable {
		let id = UUID()
		let AbreviacionCiudad: String
		let NombreCompleto: String
}
