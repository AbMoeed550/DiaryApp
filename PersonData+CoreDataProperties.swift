//
//  PersonData+CoreDataProperties.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 17/07/2025.
//
//

import Foundation
import CoreData


extension PersonData {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<PersonData> {
        return NSFetchRequest<PersonData>(entityName: "PersonData")
    }

    @NSManaged public var date: Date?
    @NSManaged public var id: String?
    @NSManaged public var image: Data?
    @NSManaged public var notes: String?
    @NSManaged public var title: String?
    @NSManaged public var owner: Person?

}

extension PersonData : Identifiable {

}
