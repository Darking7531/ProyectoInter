//
//  ProyectoInterApp.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import SwiftUI

@main
struct ProyectoInterApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
