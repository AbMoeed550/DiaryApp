//
//  Person+CoreDataProperties.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 17/07/2025.
//
//

import Foundation
import CoreData


extension Person {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Person> {
        return NSFetchRequest<Person>(entityName: "Person")
    }

    @NSManaged public var email: String?
    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var password: String?
    @NSManaged public var entries: PersonData?

}

extension Person : Identifiable {

}
