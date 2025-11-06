//
//  LocalidadEntity+CoreDataProperties.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//
//

import Foundation
import CoreData


extension LocalidadEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<LocalidadEntity> {
        return NSFetchRequest<LocalidadEntity>(entityName: "LocalidadEntity")
    }

    @NSManaged public var abreviacionCiudad: String?
    @NSManaged public var nombreCompleto: String?

}

extension LocalidadEntity : Identifiable {

}
