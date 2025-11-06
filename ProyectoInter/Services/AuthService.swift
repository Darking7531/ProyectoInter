//
//  AuthService.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

final class AuthService {
		private let httpClient: HTTPClientProtocol
		private let endpoint = "https://apitesting.interrapidisimo.co/FtEntregaElectronica/MultiCanales/ApiSeguridadPruebas/api/Seguridad/AuthenticaUsuarioApp"

		init(httpClient: HTTPClientProtocol = HTTPClient()) {
				self.httpClient = httpClient
		}

		func authenticate(user: String, password: String) async throws -> User {
				let headers: [String: String] = [
						"Usuario": user,
						"Identificacion": "987204545",
						"Accept": "text/json",
						"IdUsuario": user,
						"IdCentroServicio": "1295",
						"NombreCentroServicio": "PTO/BOGOTA/CUND/COL/OF PRINCIPAL - CRA 30 # 7-45",
						"IdAplicativoOrigen": "9",
						"Content-Type": "application/json"
				]

				let body = AuthBody(
						Mac: "",
						NomAplicacion: "Controller APP",
						Password: "SW50ZXIyMDIx\n",
						Path: "",
						Usuario: "cGFtLm1lcmVkeTIx\n"
				)

				let bodyData = try JSONEncoder().encode(body)

				let request = try RequestBuilder.buildRequest(
						baseURL: endpoint,
						method: .POST,
						headers: headers,
						body: bodyData
				)

				let userResponse = try await httpClient.performRequest(request, decodeTo: User.self)
					DataManager.shared.clearUser()
					DataManager.shared.saveUser(userResponse)

					return userResponse
		}
	
	private func persistUser(_ user: User) {
			DataManager.shared.clearUser()
			DataManager.shared.saveUser(user)
	}
	
}

struct AuthBody: Codable {
		let Mac: String
		let NomAplicacion: String
		let Password: String
		let Path: String
		let Usuario: String
}
