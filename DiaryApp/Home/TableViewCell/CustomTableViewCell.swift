//
//  CustomTableViewCell.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 04/07/2025.
//

import UIKit

class CustomTableViewCell: UITableViewCell {
    
    static let identifier = "CustomTableViewCell"
    private let container = GenericView(backgroundColor: UIColor.systemBrown.withAlphaComponent(0.4), cornerRadius: 20)
    private let dateLabel = GenericLabel(text: "Date", textColor: .black, fontWeight: .regular)
    private let titleLabel = GenericLabel(text: "text",textColor: .black, fontSize: 20, fontWeight: .bold)
    private let noteLabel: UILabel = {
        let label = GenericLabel(text: "there is your thoughs", textColor: .black, fontWeight: .regular)
        label.numberOfLines = 1
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupView()
        selectionStyle = .none
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(date: String, title: String, note: String, backgroundColor: UIColor) {
        dateLabel.text = date
        titleLabel.text = title
        noteLabel.text = note
        container.backgroundColor = backgroundColor.withAlphaComponent(0.4)
    }

    
    private func setupView(){
      self.backgroundColor = .clear
        self.addSubview(container)
        container.addSubview(dateLabel)
        container.addSubview(titleLabel)
        container.addSubview(noteLabel)
        
        NSLayoutConstraint.activate([
            
            container.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor,constant: 10),
            container.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            container.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            container.heightAnchor.constraint(equalToConstant: 100),
            
            dateLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 16),
            dateLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 10),
            
            titleLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -10),
            
            noteLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor),
            noteLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 10),
            noteLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor,constant: -10)
        ])
    }
}

