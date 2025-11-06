//
//  HTTPClient.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

protocol HTTPClientProtocol {
		func performRequest<T: Decodable>(
				_ request: URLRequest,
				decodeTo type: T.Type
		) async throws -> T
}

final class HTTPClient: HTTPClientProtocol {
		func performRequest<T: Decodable>(
				_ request: URLRequest,
				decodeTo type: T.Type
		) async throws -> T {
				let (data, response): (Data, URLResponse)
				do {
						(data, response) = try await URLSession.shared.data(for: request)
				} catch {
						throw APIError.networkError(error)
				}

				guard let httpResponse = response as? HTTPURLResponse else {
						throw APIError.invalidResponse
				}

				guard (200..<300).contains(httpResponse.statusCode) else {
						throw APIError.httpError(httpResponse.statusCode)
				}

				do {
						let decodedData = try JSONDecoder().decode(T.self, from: data)
						return decodedData
				} catch {
						throw APIError.decodingError(error)
				}
		}
}
