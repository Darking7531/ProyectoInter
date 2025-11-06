//
//  LocalidadesService.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

final class LocalidadesService {
		private let httpClient: HTTPClientProtocol
		private let endpoint = "https://apitesting.interrapidisimo.co/apicontrollerpruebas/api/ParametrosFramework/ObtenerLocalidadesRecogidas"

		init(httpClient: HTTPClientProtocol = HTTPClient()) {
				self.httpClient = httpClient
		}

			
			func fetchLocalidades() async throws -> [Localidad] {
					do {
							let request = try RequestBuilder.buildRequest(baseURL: endpoint)
							let localidades = try await httpClient.performRequest(request, decodeTo: [Localidad].self)
							DataManager.shared.saveLocalidades(localidades)
							return localidades
					} catch {
							print("⚠️ Error de red, usando datos locales: \(error.localizedDescription)")
							let cached = DataManager.shared.fetchLocalidades()
							return cached.map { Localidad(AbreviacionCiudad: $0.abreviacionCiudad ?? "", NombreCompleto: $0.nombreCompleto ?? "") }
					}
			}

}

