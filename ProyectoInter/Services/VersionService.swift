//
//  VersionService.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

final class VersionService {
		private let httpClient: HTTPClientProtocol
		private let endpoint = "https://apitesting.interrapidisimo.co/apicontrollerpruebas/api/ParametrosFramework/ConsultarParametrosFramework/VPStoreAppControl"

		init(httpClient: HTTPClientProtocol = HTTPClient()) {
				self.httpClient = httpClient
		}

		func fetchVersion() async throws -> VersionInfo {
				let request = try RequestBuilder.buildRequest(baseURL: endpoint)
				let versionInfo = try await httpClient.performRequest(request, decodeTo: VersionInfo.self)
				return versionInfo
		}

		/// Compara la versión local con la del servidor
		func checkAppVersion() async -> String {
				do {
						let serverVersion = try await fetchVersion()
						let localVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "0.0"

						if serverVersion.version > localVersion {
								return "Tu versión (\(localVersion)) es inferior a la oficial (\(serverVersion.version))."
						} else if serverVersion.version < localVersion {
								return "Tu versión local es superior a la oficial."
						} else {
								return "Estás en la versión oficial."
						}
				} catch {
						return "Error al consultar versión: \(error.localizedDescription)"
				}
		}
}
