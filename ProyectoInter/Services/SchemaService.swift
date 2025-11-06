//
//  SchemaService.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

final class SchemaService {
		private let httpClient: HTTPClientProtocol
		private let endpoint = "https://apitesting.interrapidisimo.co/apicontrollerpruebas/api/SincronizadorDatos/ObtenerEsquema/true"

		init(httpClient: HTTPClientProtocol = HTTPClient()) {
				self.httpClient = httpClient
		}

		func fetchSchema() async throws -> [TableDefinition] {
				let request = try RequestBuilder.buildRequest(baseURL: endpoint)
				let schema = try await httpClient.performRequest(request, decodeTo: [TableDefinition].self)

				DataManager.shared.saveTables(schema)

				return schema
		}
}

