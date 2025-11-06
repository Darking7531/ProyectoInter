//
//  Persistence.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import CoreData

final class PersistenceController {
		static let shared = PersistenceController()

		let container: NSPersistentContainer

		init(inMemory: Bool = false) {
				container = NSPersistentContainer(name: "VPStoreApp")
				if inMemory {
						container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
				}
				container.loadPersistentStores { _, error in
						if let error = error as NSError? {
								fatalError("Unresolved Core Data error \(error), \(error.userInfo)")
						}
				}
				container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
		}

		var context: NSManagedObjectContext {
				container.viewContext
		}

		func saveContext() {
				let context = container.viewContext
				if context.hasChanges {
						do {
								try context.save()
						} catch {
								print("Error al guardar en Core Data: \(error.localizedDescription)")
						}
				}
		}
}
