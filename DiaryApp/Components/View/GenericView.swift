//
//  GenericView.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 25/06/2025.
//

import UIKit

class GenericView: UIView {

    init(
        backgroundColor: UIColor = .clear,
        cornerRadius: CGFloat = 0,
        borderColor: UIColor = .clear,
        borderWidth: CGFloat = 0
        
    ){
        super.init(frame: .zero)
        self.backgroundColor = backgroundColor
        self.layer.cornerRadius = cornerRadius
        self.layer.borderColor = borderColor.cgColor
        self.layer.borderWidth = borderWidth
        self.translatesAutoresizingMaskIntoConstraints = false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
