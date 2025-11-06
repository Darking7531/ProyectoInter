//
//  DataManager.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import CoreData

final class DataManager {
		static let shared = DataManager()
		private let context = PersistenceController.shared.context

		private init() {}

		// MARK: - User
		func saveUser(_ user: User) {
				let entity = UserEntity(context: context)
				entity.usuario = user.Usuario
				entity.identificacion = user.Identificacion
				entity.nombre = user.Nombre
				saveContext()
		}

		func fetchUser() -> UserEntity? {
				let request: NSFetchRequest<UserEntity> = UserEntity.fetchRequest()
				return try? context.fetch(request).first
		}

		func clearUser() {
				let request: NSFetchRequest<NSFetchRequestResult> = UserEntity.fetchRequest()
				let deleteRequest = NSBatchDeleteRequest(fetchRequest: request)
				try? context.execute(deleteRequest)
				saveContext()
		}

		// MARK: - Tables
		func saveTables(_ tables: [TableDefinition]) {
				tables.forEach { table in
						let entity = TableEntity(context: context)
						entity.tableName = table.tableName
						entity.columns = table.columns.joined(separator: ",")
				}
				saveContext()
		}

		func fetchTables() -> [TableEntity] {
				let request: NSFetchRequest<TableEntity> = TableEntity.fetchRequest()
				return (try? context.fetch(request)) ?? []
		}

		// MARK: - Localidades
		func saveLocalidades(_ localidades: [Localidad]) {
				localidades.forEach { loc in
						let entity = LocalidadEntity(context: context)
						entity.abreviacionCiudad = loc.AbreviacionCiudad
						entity.nombreCompleto = loc.NombreCompleto
				}
				saveContext()
		}

		func fetchLocalidades() -> [LocalidadEntity] {
				let request: NSFetchRequest<LocalidadEntity> = LocalidadEntity.fetchRequest()
				return (try? context.fetch(request)) ?? []
		}

		// MARK: - Save helper
		private func saveContext() {
				PersistenceController.shared.saveContext()
		}
}
