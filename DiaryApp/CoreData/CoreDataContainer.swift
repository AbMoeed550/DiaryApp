//
//  CoreDataContainer.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 01/07/2025.
//

import Foundation
import CoreData

class PersistanceContainer {
    
    static let shared = PersistanceContainer()
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "DiaryApp")
        container.loadPersistentStores {(_, error) in
            if let error = error {
                fatalError("Unresolved Error \(error)")
            }
        }
        return container
    }()
    var context: NSManagedObjectContext{
        return persistentContainer.viewContext
    }
    func saveContext(){
        let context = persistentContainer.viewContext
        if context.hasChanges{
            do{
                try context.save()
                print("context saved successfully")
            }catch{
                let nserror = error as NSError
                fatalError("Unresolved Error \(nserror),\(nserror.userInfo)")
            }
        }
    }
}
