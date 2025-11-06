//
//  TableEntity+CoreDataProperties.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//
//

import Foundation
import CoreData


extension TableEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TableEntity> {
        return NSFetchRequest<TableEntity>(entityName: "TableEntity")
    }

    @NSManaged public var tableName: String?
    @NSManaged public var columns: String?

}

extension TableEntity : Identifiable {

}
