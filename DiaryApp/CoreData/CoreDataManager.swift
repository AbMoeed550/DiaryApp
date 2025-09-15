//
//  CoreDataManager.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 01/07/2025.
//

import Foundation
import CoreData

class CoreDataManager{
    
    static let shared = CoreDataManager()
    let context = PersistanceContainer.shared.context
    func registerUser(name: String, email: String, password: String, context: NSManagedObjectContext) -> Person? {
        if doesUserExist(email: email, context: context){
            print("already have an account")
            return nil
        }
        let user = Person(context: context)
        user.id = UUID()
        user.name = name
        user.email = email
        user.password = password
        do{
            try context.save()
            SessionManager.shared.currentUser = user
            return user
        }catch{
            print("Failed to save user: \(error)")
            return nil
        }
    }
    func doesUserExist(email: String, context: NSManagedObjectContext) -> Bool {
        let request = Person.fetchRequest()
        request.predicate = NSPredicate(format: "email == %@", email)
        if let result = try? context.fetch(request){
            return !result.isEmpty
        }
        return false
    }
    func loginUser(email: String, password: String, context: NSManagedObjectContext) -> Person? {
        let fetchRequest: NSFetchRequest<Person> = Person.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "email == %@ AND password == %@", email, password)
        do {
            let result = try context.fetch(fetchRequest)
            if let user = result.first {
                SessionManager.shared.currentUser = user
                print("Login Success for user: \(user.email ?? "")")
                return user
            }
        } catch {
            print("Login error:", error)
        }
        return nil
    }
    func registerData(date: Date,title: String, notes: String, id: String? = nil) -> PersonData? {
        guard let currentUser = SessionManager.shared.currentUser else {
            print("No logged-in user!")
            return nil
        }
        let entry = PersonData(context: context)
        entry.id = id?.isEmpty == false ? id : UUID().uuidString
        entry.date = date
        entry.title = title
        entry.notes = notes
        entry.owner = currentUser
        do {
            try context.save()
            print("Saved entry with ID: \(entry.id ?? "nil")")
            return entry
        } catch {
            print("Failed to save data: \(error)")
            return nil
        }
    }
    func imageSave(image: Data, context: NSManagedObjectContext) -> PersonData? {
        guard let currentUser = SessionManager.shared.currentUser else {
            print("No logged-in user!")
            return nil
        }
        let entry = PersonData(context: context)
        entry.id = UUID().uuidString
        entry.image = image
        entry.owner = currentUser
        do {
            try context.save()
            print("Image saved for user: \(currentUser.email ?? "")")
            return entry
        } catch {
            print("Failed to save image: \(error)")
            return nil
        }
    }
    func fetchEntriesForCurrentUser(context: NSManagedObjectContext, onlyDiaryEntries: Bool = false) -> [PersonData] {
        guard let currentUser = SessionManager.shared.currentUser else {
            return []
        }
        print("current user is //\(currentUser)")
        let request: NSFetchRequest<PersonData> = PersonData.fetchRequest()
        if onlyDiaryEntries {
            request.predicate = NSPredicate(format: "owner == %@ AND (title != nil)", currentUser)
        } else {
            request.predicate = NSPredicate(format: "owner == %@", currentUser)
        }
        do {
            let records = try context.fetch(request)
            return records
        } catch {
            print("Failed to fetch current user entries: \(error)")
            return []
        }
    }
    func delete(person: PersonData) {
        context.delete(person)
        do {
            try context.save()
        } catch {
            print(" Failed to delete person: \(error.localizedDescription)")
        }
    }
    func update(person: PersonData, date: Date, title: String, notes: String) -> Bool {
        person.date = date
        person.title = title
        person.notes = notes
        do {
            try context.save()
            print("Task updated successfully")
            return true
        } catch {
            print("Error updating task: \(error)")
            return false
        }
    }
}
