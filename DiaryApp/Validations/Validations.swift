//
//  Validations.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 30/06/2025.
//

import Foundation

class Validations{
    
    static func isNameValid(_ name: String) -> Bool {
        let trimmed = name.replacingOccurrences(of: " ", with: "")
        return trimmed.count >= 3
    }
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format:"SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }
    static func isValidPassword(_ password: String) -> Bool {
        return password.count >= 6 && !password.contains(" ")
    }
    
    
}
