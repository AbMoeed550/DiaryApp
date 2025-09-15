//
//  SignupViewModel.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 30/06/2025.
//

import Foundation
class SignupViewModel{
    func validateUser(_ user: Users) -> (Bool, String){
        
        guard !user.name.isEmpty, !user.email.isEmpty, !user.password.isEmpty else {
            return(false, "All field are required")
        }
        guard Validations.isNameValid(user.name) else {
            return(false, "name should be atlest 3 character")
        }
        guard Validations.isValidEmail(user.email) else {
            return(false, "Invalid email formate")
        }
        guard Validations.isValidPassword(user.password) else {
            return(false,"Password must be at least 6 characters and password should not contain spaces.")
        }
        return (true, " ")
    }
}
