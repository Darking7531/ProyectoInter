//
//  APIError.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

enum APIError: Error, LocalizedError {
		case invalidURL
		case networkError(Error)
		case invalidResponse
		case httpError(Int)
		case decodingError(Error)
		case unknown

		var errorDescription: String? {
				switch self {
				case .invalidURL:
						return "La URL proporcionada no es válida."
				case .networkError(let error):
						return "Error de red: \(error.localizedDescription)"
				case .invalidResponse:
						return "La respuesta del servidor no es válida."
				case .httpError(let statusCode):
						return "Error HTTP con código: \(statusCode)"
				case .decodingError(let error):
						return "Error al decodificar los datos: \(error.localizedDescription)"
				case .unknown:
						return "Ha ocurrido un error desconocido."
				}
		}
}
