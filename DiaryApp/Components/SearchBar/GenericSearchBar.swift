//
//  GenericSearchBar.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 01/07/2025.
//

import UIKit
class GenericSearchBar: UISearchBar {

    init(
        placeholder: String = "Search",
        style: UISearchBar.Style = .minimal,
        showsCancelButton: Bool = false,
        delegate: UISearchBarDelegate? = nil
    ) {
        super.init(frame: .zero)
        self.placeholder = placeholder
        self.searchBarStyle = style
        self.showsCancelButton = showsCancelButton
        self.delegate = delegate
        self.isUserInteractionEnabled = true
        self.translatesAutoresizingMaskIntoConstraints = false
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

