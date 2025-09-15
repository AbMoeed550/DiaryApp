//
//  GenericButton.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 25/06/2025.
//

import UIKit

class GenericButton: UIButton {

    init(
        title: String,
        titleColor: UIColor = .white,
        backgroundColor: UIColor = .systemBlue,
        fontSize: CGFloat = 18,
        fontWieght: UIFont.Weight = .bold,
        cornerRadius: CGFloat = 20,
    ){
        super.init(frame: .zero)
        self.setTitle(title, for: .normal)
        self.setTitleColor(titleColor,for: .normal)
        self.titleLabel?.font = .systemFont(ofSize: fontSize, weight: fontWieght)
        self.backgroundColor = backgroundColor
        self.layer.cornerRadius = cornerRadius
        self.translatesAutoresizingMaskIntoConstraints = false
        self.clipsToBounds = true
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
