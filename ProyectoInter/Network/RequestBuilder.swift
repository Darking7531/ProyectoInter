//
//  RequestBuilder.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

enum HTTPMethod: String {
		case GET
		case POST
		case PUT
		case DELETE
}

struct RequestBuilder {
		static func buildRequest(
				baseURL: String,
				path: String = "",
				method: HTTPMethod = .GET,
				headers: [String: String]? = nil,
				body: Data? = nil
		) throws -> URLRequest {
				guard let url = URL(string: baseURL + path) else {
						throw APIError.invalidURL
				}

				var request = URLRequest(url: url)
				request.httpMethod = method.rawValue
				request.httpBody = body

				// Agrega headers personalizados
				headers?.forEach { key, value in
						request.setValue(value, forHTTPHeaderField: key)
				}

				return request
		}
}
