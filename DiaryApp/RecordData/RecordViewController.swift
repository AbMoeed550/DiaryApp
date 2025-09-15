import UIKit

class RecordViewController: UIViewController {
    
    private let context = PersistanceContainer.shared.context
    private var entries: [PersonData] = []
    private let recordBackImage = GenericImage(image: UIImage(named: "6"), contentMode: .scaleAspectFill)
    
    private lazy var calendarPicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.translatesAutoresizingMaskIntoConstraints = false
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .inline
        picker.addTarget(self, action: #selector(dateSelect), for: .valueChanged)
        return picker
    }()
    
    private let calenderTableView = GenericTableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        calenderTableView.tableView.delegate = self
        calenderTableView.tableView.dataSource = self
        calenderTableView.tableView.register(CustomTableViewCell.self, forCellReuseIdentifier: CustomTableViewCell.identifier)
        setupView()
        fetchEntries(for: Date())
        
        // Start hidden for initial animation
        calendarPicker.alpha = 0
        calenderTableView.alpha = 0
        calenderTableView.transform = CGAffineTransform(translationX: 0, y: 30)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        animateInitialLoad()
    }
    
    // MARK: - UI Setup
    private func setupView() {
        view.backgroundColor = .white
        view.addSubview(recordBackImage)
        view.addSubview(calendarPicker)
        view.addSubview(calenderTableView)
        
        NSLayoutConstraint.activate([
            recordBackImage.topAnchor.constraint(equalTo: view.topAnchor),
            recordBackImage.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            recordBackImage.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            recordBackImage.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            calendarPicker.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            calendarPicker.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            calendarPicker.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            calendarPicker.heightAnchor.constraint(equalToConstant: 330),
            
            calenderTableView.topAnchor.constraint(equalTo: calendarPicker.bottomAnchor),
            calenderTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            calenderTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            calenderTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    // MARK: - Data Handling
    private func fetchEntries(for date: Date) {
        let allEntries = CoreDataManager.shared.fetchEntriesForCurrentUser(context: context)
        let calendar = Calendar.current
        entries = allEntries.filter {
            guard let entryDate = $0.date else { return false }
            return calendar.isDate(entryDate, inSameDayAs: date)
        }
        calenderTableView.tableView.reloadData()
        
        // Animate new cells after reload
        animateTableCells()
    }
    
    // MARK: - Animations
    private func animateInitialLoad() {
        UIView.animate(withDuration: 0.7, delay: 0, options: [.curveEaseInOut]) {
            self.calendarPicker.alpha = 1
            self.calenderTableView.alpha = 1
            self.calenderTableView.transform = .identity
        }
    }
    
    private func animateTableCells() {
        let cells = calenderTableView.tableView.visibleCells
        let tableHeight = calenderTableView.tableView.bounds.size.height
        
        for (index, cell) in cells.enumerated() {
            cell.transform = CGAffineTransform(translationX: 0, y: tableHeight)
            cell.alpha = 0
            
            UIView.animate(withDuration: 0.7,
                           delay: 0.05 * Double(index),
                           usingSpringWithDamping: 0.8,
                           initialSpringVelocity: 0.5,
                           options: [.curveEaseInOut],
                           animations: {
                cell.transform = .identity
                cell.alpha = 1
            })
        }
    }
    
    // MARK: - Actions
    @objc private func dateSelect() {
        let selectedDate = calendarPicker.date
        fetchEntries(for: selectedDate)
    }
}

extension RecordViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return entries.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: CustomTableViewCell.identifier, for: indexPath) as? CustomTableViewCell else {
            fatalError("Cell can't be dequeued")
        }
        
        let entry = entries[indexPath.row]
        let dateString = formattedDate(entry.date)
        let title = entry.title ?? ""
        let note = entry.notes ?? ""
        let isEven = indexPath.row % 2 == 0
        let backgroundColor = isEven ? UIColor.systemBrown : UIColor.systemGreen
        
        cell.configure(date: dateString, title: title, note: note, backgroundColor: backgroundColor)
        return cell
    }
    
    private func formattedDate(_ date: Date?) -> String {
        guard let date = date else { return "" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
}
