//
//  LoginViewModel.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 30/06/2025.
//

import Foundation
class LoginViewModel {
    func validateUser(_ user: Users) -> (Bool, String) {
        
        //    guard Validations.isNameValid(user.name) else {
        //        return (false, "Name should be of 3 alphabet ")
        //    }
        guard !user.email.isEmpty, !user.password.isEmpty else {
            return (false, " All Fields are required")
        }
        guard Validations.isValidEmail(user.email) else {
            return (false, "Invalid email formate")
        }
        guard Validations.isValidPassword(user.password) else {
            return (false, "Password must be atleast 6 characters and password should not contain spaces")
        }
        return (true, " ")
    }
}
