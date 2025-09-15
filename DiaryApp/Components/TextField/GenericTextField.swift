//
//  GenericTextField.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 25/06/2025.
//

import UIKit

class GenericTextField: UITextField {
    init(
        placeholder: String,
        textColor: UIColor = .black,
        backgroundColor: UIColor = .clear,
        borderStyle: UITextField.BorderStyle = .roundedRect,
        isSecure: Bool = false
        
    ){
        super.init(frame: .zero)
        self.placeholder = placeholder
        self.textColor = textColor
        self.backgroundColor = backgroundColor
        self.borderStyle = borderStyle
        self.isSecureTextEntry = isSecure
        self.keyboardType = .default
        self.translatesAutoresizingMaskIntoConstraints =  false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
