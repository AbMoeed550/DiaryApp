//
//  GenericImage.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 25/06/2025.
//

import UIKit

class GenericImage: UIImageView {
    
    init(image: UIImage? = nil,
         contentMode: UIView.ContentMode = .scaleAspectFill,
         cornerRadius: CGFloat = 0,
         clipsToBounds: Bool = true) {
        super.init(frame: .zero)
        self.image = image
        self.contentMode = contentMode
        self.layer.cornerRadius = cornerRadius
        self.clipsToBounds = clipsToBounds
        self.translatesAutoresizingMaskIntoConstraints = false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
