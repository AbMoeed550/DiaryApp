//
//  HomeViewController.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 01/07/2025.
//

import UIKit

protocol DiaryEntryDelegate {
    func didEditedEntry(person: PersonData, date: Date, title: String, notes: String)
    func didEnteredNewEntry(date: Date, title: String, notes: String)
}

class HomeViewController: UIViewController {
    
    private let context = PersistanceContainer.shared.context
    private var allEntries: [PersonData] = []
    private var entries: [PersonData] = []
    
    private lazy var searchBar = GenericSearchBar(placeholder: "Search here...", style: .minimal, showsCancelButton: false, delegate: self)
    private let homeImage = GenericImage(image: UIImage(named: "5"), contentMode: .scaleAspectFit)
    private let diaryTableView = GenericTableView()
    
    private let addButtonBackView: UIView = {
        let backView = GenericView(backgroundColor: .systemBrown, cornerRadius: 25)
        backView.layer.shadowColor = UIColor.black.cgColor
        backView.layer.shadowOpacity = 2
        backView.layer.shadowOffset = .zero
        return backView
    }()
    
    private let addButton: UIButton = {
        let button = GenericButton(title: "", titleColor: .blue, backgroundColor: .clear)
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        button.tintColor = .white
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        diaryTableView.tableView.delegate = self
        diaryTableView.tableView.dataSource = self
        setupView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        allEntries = CoreDataManager.shared.fetchEntriesForCurrentUser(context: context, onlyDiaryEntries: true)
        entries = allEntries
        diaryTableView.tableView.reloadData()
        
        // Reset initial states for animation
        prepareForAnimation()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        performEntryAnimation()
    }
    
    private func setupView() {
        view.backgroundColor = .white
        view.addSubview(searchBar)
        view.addSubview(homeImage)
        view.addSubview(diaryTableView)
        view.addSubview(addButtonBackView)
        view.addSubview(addButton)
        
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            homeImage.topAnchor.constraint(equalTo: searchBar.bottomAnchor),
            homeImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            homeImage.heightAnchor.constraint(equalToConstant: 150),
            homeImage.widthAnchor.constraint(equalToConstant: 350),
            
            diaryTableView.topAnchor.constraint(equalTo: homeImage.bottomAnchor),
            diaryTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            diaryTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            diaryTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            addButtonBackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            addButtonBackView.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 150),
            addButtonBackView.heightAnchor.constraint(equalToConstant: 50),
            addButtonBackView.widthAnchor.constraint(equalToConstant: 50),
            
            addButton.centerXAnchor.constraint(equalTo: addButtonBackView.centerXAnchor),
            addButton.centerYAnchor.constraint(equalTo: addButtonBackView.centerYAnchor)
        ])
        
        addButton.addTarget(self, action: #selector(addButtonTap), for: .touchUpInside)
    }
    
    // MARK: - Animation Setup
    private func prepareForAnimation() {
        view.alpha = 0
        homeImage.transform = CGAffineTransform(translationX: 0, y: -50)
        diaryTableView.transform = CGAffineTransform(translationX: 0, y: 50)
        addButtonBackView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        addButtonBackView.alpha = 0
    }
    
    private func performEntryAnimation() {
        UIView.animate(withDuration: 0.6, delay: 0, options: [.curveEaseOut], animations: {
            self.view.alpha = 1
            self.homeImage.transform = .identity
            self.diaryTableView.transform = .identity
        }, completion: nil)
        
        UIView.animate(withDuration: 0.4, delay: 0.3, options: [.curveEaseOut], animations: {
            self.addButtonBackView.alpha = 1
            self.addButtonBackView.transform = .identity
        }, completion: nil)
    }
    
    @objc private func addButtonTap() {
        let addVc = AddViewController()
        addVc.delegate = self
        navigationController?.pushViewController(addVc, animated: true)
    }
}

extension HomeViewController: UITableViewDelegate, UITableViewDataSource, UISearchBarDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return entries.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: CustomTableViewCell.identifier, for: indexPath) as? CustomTableViewCell else {
            return CustomTableViewCell()
        }
        let entry = entries[indexPath.row]
        let isEven = indexPath.row % 2 == 0
        let backgroundColor = isEven ? UIColor.systemBrown : UIColor.systemGreen
        cell.configure(
            date: formattedDate(entry.date),
            title: entry.title ?? "",
            note: entry.notes ?? "",
            backgroundColor: backgroundColor
        )
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let alert = UIAlertController(title: "Confirm Delete", message: "Are you sure you want to delete this entry?", preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
            
            alert.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: { _ in
                let deletedEntry = self.entries[indexPath.row]
                CoreDataManager.shared.delete(person: deletedEntry)
                self.entries.remove(at: indexPath.row)
                tableView.deleteRows(at: [indexPath], with: .fade)
            }))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let data = entries[indexPath.row]
        let addVc = AddViewController()
        addVc.personData = data
        addVc.delegate = self
        navigationController?.pushViewController(addVc, animated: true)
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        entries = searchText.isEmpty ? allEntries : allEntries.filter {
            $0.title?.lowercased().contains(searchText.lowercased()) == true
        }
        diaryTableView.tableView.reloadData()
    }
    
    private func formattedDate(_ date: Date?) -> String {
        guard let date = date else { return "" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

extension HomeViewController: DiaryEntryDelegate {
    
    func didEnteredNewEntry(date: Date, title: String, notes: String) {
        if (CoreDataManager.shared.registerData(date: date, title: title, notes: notes) != nil){
            print("data registered")
        } else {
            print("data not registered")
        }
    }
    
    func didEditedEntry(person: PersonData, date: Date, title: String, notes: String) {
        if CoreDataManager.shared.update(person: person, date: date, title: title, notes: notes) {
            print("data updated")
        } else {
            print("data not updated")
        }
    }
}
