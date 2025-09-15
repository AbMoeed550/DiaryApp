//
//  AddViewController.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 01/07/2025.
//

import UIKit

class AddViewController: UIViewController {
    
    private let context = PersistanceContainer.shared.context
    var personData: PersonData?
    private let viewmodel = AddViewModel()
    private let addBackImage =  GenericImage(image: UIImage(named: "6"), contentMode: .scaleAspectFill)
    private let newEntryLabel = GenericLabel(text: "New Entry ",textColor: .black ,fontSize: 25, fontWeight: .bold)
    private let tickButton : UIButton = {
        let button = GenericButton(title: "", titleColor: .blue, backgroundColor: .clear,)
        button.setImage(UIImage(systemName: "checkmark"), for: .normal)
        button.tintColor = .black
        return button
    }()
    private let datePickerTextField: UITextField = {
        let textField = GenericTextField(placeholder: "Select date", textColor: .black, backgroundColor: .clear, borderStyle: .none)
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .wheels
        picker.addTarget(nil, action: #selector(dateChanged), for: .valueChanged)
        textField.inputView = picker
        return textField
    }()
    private let titleField: UITextField = {
        let textField = GenericTextField(placeholder: "", textColor: .black,borderStyle: .none,  )
        textField.font = UIFont.boldSystemFont(ofSize: 20)
        let attributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.lightGray,
            .font: UIFont.boldSystemFont(ofSize: 20)
        ]
        textField.attributedPlaceholder = NSAttributedString(string: "Title", attributes: attributes)
        return textField
    }()
    private lazy var writeNote: UITextView = {
        let textView = UITextView()
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.font = .systemFont(ofSize: 16)
        textView.text = "Write your thoughts here..."
        textView.textColor = .lightGray
        textView.backgroundColor = .clear
        textView.isScrollEnabled = true
        textView.delegate = self
        return textView
    }()
    var delegate: DiaryEntryDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupView()
        showData()
    }
    private func showData(){
        if let person = personData {
            titleField.text = person.title
            writeNote.text = person.notes
            datePickerTextField.text = formattedDate(person.date)
        }
    }
    private func formattedDate(_ date: Date?) -> String {
        guard let date = date else { return "" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
    private func setupView(){
        view.backgroundColor = .white
        view.addSubview(addBackImage)
        view.addSubview(newEntryLabel)
        view.addSubview(tickButton)
        view.addSubview(datePickerTextField)
        view.addSubview(titleField)
        view.addSubview(writeNote)
        
        NSLayoutConstraint.activate([
            addBackImage.topAnchor.constraint(equalTo: view.topAnchor),
            addBackImage.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            addBackImage.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            addBackImage.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            newEntryLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            newEntryLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            tickButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tickButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tickButton.widthAnchor.constraint(equalToConstant: 80),
            
            datePickerTextField.topAnchor.constraint(equalTo: newEntryLabel.bottomAnchor, constant: 10),
            datePickerTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            datePickerTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            titleField.topAnchor.constraint(equalTo: datePickerTextField.bottomAnchor, constant: 15),
            titleField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            writeNote.topAnchor.constraint(equalTo: titleField.bottomAnchor, constant: 10),
            writeNote.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            writeNote.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            writeNote.heightAnchor.constraint(equalToConstant: 500)
        ])
        tickButton.addTarget(self, action: #selector(tickButtonTap), for: .touchUpInside)
    }
    private func showAlert(_ message: String){
        let alert = UIAlertController(title: "Validation Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    @objc func tickButtonTap() {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        let title = titleField.text ?? ""
        let notes = writeNote.text ?? ""
        let date = formatter.date(from: datePickerTextField.text ?? "") ?? personData?.date
        guard let finalDate = date else {
            showAlert("Invalid date.")
            return
        }
        let userInput = PersonInfo(date: finalDate, notes: notes, title: title, id: UUID())
        let (isValid, message) = viewmodel.validateUser(userInput)
        guard isValid else {
            showAlert(message)
            return
        }
        if let entry = personData {
            
            delegate?.didEditedEntry(person: entry, date: finalDate, title: title, notes: notes)
        } else {
            delegate?.didEnteredNewEntry(date: finalDate, title: title, notes: notes)
        }
        navigationController?.popViewController(animated: true)
    }
    @objc private func dateChanged(_ sender: UIDatePicker) {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        datePickerTextField.text = formatter.string(from: sender.date)
    }
    
}

extension AddViewController: UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == "Write your thoughts here..." && textView.textColor == .lightGray {
            textView.text = ""
            textView.textColor = .black
        }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            textView.text = "Write your thoughts here..."
            textView.textColor = .lightGray
        }
    }
}

