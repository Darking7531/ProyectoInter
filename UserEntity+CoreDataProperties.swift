//
//  UserEntity+CoreDataProperties.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//
//

import Foundation
import CoreData


extension UserEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<UserEntity> {
        return NSFetchRequest<UserEntity>(entityName: "UserEntity")
    }

    @NSManaged public var usuario: String?
    @NSManaged public var identificacion: String?
    @NSManaged public var nombre: String?

}

extension UserEntity : Identifiable {

}
