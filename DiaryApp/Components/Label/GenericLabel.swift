//
//  GenericLabel.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 25/06/2025.
//

import UIKit

class GenericLabel: UILabel {

    init(
        text: String,
        textColor: UIColor = .black,
        fontSize: CGFloat = 18,
        fontWeight: UIFont.Weight = .bold,
    ){
        super.init(frame: .zero)
        self.text = text
        self.font = .systemFont(ofSize: fontSize, weight: fontWeight)
        self.textColor = textColor
        self.translatesAutoresizingMaskIntoConstraints = false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
