//
//  ProfileViewController.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 03/07/2025.
//

import UIKit

class ProfileViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    private let context = PersistanceContainer.shared.context
    
    // MARK: - UI Elements
    private let profileBackView = GenericImage(image: UIImage(named: "6"), contentMode: .scaleAspectFill)
    private let textBackgroundImage = GenericImage(image: UIImage(named: "7"), contentMode: .scaleAspectFit)
    private let myProfileLabel = GenericLabel(text: "My Profile", textColor: .black, fontSize: 20, fontWeight: .bold)
    private let imageBackView = GenericView(backgroundColor: .systemGray2, cornerRadius: 100)
    
    private lazy var profileImage: UIImageView = {
        let image = GenericImage(image: UIImage(systemName: "person.fill"), contentMode: .scaleAspectFill)
        image.tintColor = .systemGray4
        image.isUserInteractionEnabled = true
        image.clipsToBounds = true
        image.layer.cornerRadius = 90
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        image.addGestureRecognizer(tapGesture)
        return image
    }()
    
    private let nameLabel = GenericLabel(
        text: "\(UserDefaults.standard.value(forKey: "username") ?? "username")",
        textColor: .black,
        fontSize: 30,
        fontWeight: .bold
    )
    
    private let emailLabel = GenericLabel(
        text: "\(UserDefaults.standard.value(forKey: "email") ?? "user email")",
        textColor: .black,
        fontSize: 20,
        fontWeight: .regular
    )
    
    private let logoutButton = GenericButton(
        title: "Logout",
        titleColor: .white,
        backgroundColor: .systemBrown,
        fontSize: 20,
        fontWieght: .bold
    )
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        loadProfileImage()
        
        // Initial states for animation
        profileBackView.alpha = 0
        imageBackView.transform = CGAffineTransform(scaleX: 0.6, y: 0.6)
        imageBackView.alpha = 0
        nameLabel.transform = CGAffineTransform(translationX: 0, y: 30)
        nameLabel.alpha = 0
        emailLabel.transform = CGAffineTransform(translationX: 0, y: 30)
        emailLabel.alpha = 0
        logoutButton.transform = CGAffineTransform(translationX: 0, y: 30)
        logoutButton.alpha = 0
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        animateProfileView()
    }
    
    // MARK: - Load Profile Image
    private func loadProfileImage() {
        let entries = CoreDataManager.shared.fetchEntriesForCurrentUser(context: context)
        if let imageData = entries.first(where: { $0.image != nil })?.image {
            profileImage.image = UIImage(data: imageData)
        } else {
            profileImage.image = UIImage(systemName: "person.fill")
        }
    }
    
    // MARK: - Setup View
    private func setupView() {
        view.backgroundColor = .white
        view.addSubview(profileBackView)
        view.addSubview(textBackgroundImage)
        view.addSubview(myProfileLabel)
        view.addSubview(imageBackView)
        imageBackView.addSubview(profileImage)
        view.addSubview(nameLabel)
        view.addSubview(emailLabel)
        view.addSubview(logoutButton)
        
        NSLayoutConstraint.activate([
            profileBackView.topAnchor.constraint(equalTo: view.topAnchor),
            profileBackView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            profileBackView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            profileBackView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            textBackgroundImage.topAnchor.constraint(equalTo: view.topAnchor, constant: 40),
            textBackgroundImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textBackgroundImage.widthAnchor.constraint(equalToConstant: 500),
            textBackgroundImage.heightAnchor.constraint(equalToConstant: 150),
            
            myProfileLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 103),
            myProfileLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 5),
            
            imageBackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 130),
            imageBackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageBackView.heightAnchor.constraint(equalToConstant: 200),
            imageBackView.widthAnchor.constraint(equalToConstant: 200),
            
            profileImage.topAnchor.constraint(equalTo: imageBackView.topAnchor, constant: 10),
            profileImage.bottomAnchor.constraint(equalTo: imageBackView.bottomAnchor, constant: -10),
            profileImage.leadingAnchor.constraint(equalTo: imageBackView.leadingAnchor, constant: 10),
            profileImage.trailingAnchor.constraint(equalTo: imageBackView.trailingAnchor, constant: -10),
            
            nameLabel.topAnchor.constraint(equalTo: imageBackView.bottomAnchor, constant: 20),
            nameLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            emailLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 10),
            emailLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            logoutButton.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: 20),
            logoutButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            logoutButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            logoutButton.heightAnchor.constraint(equalToConstant: 60),
        ])
        
        logoutButton.addTarget(self, action: #selector(loggoutButtonTap), for: .touchUpInside)
    }
    
    // MARK: - Animations
    private func animateProfileView() {
        UIView.animate(withDuration: 0.5, animations: {
            self.profileBackView.alpha = 1
        })
        
        UIView.animate(withDuration: 0.7,
                       delay: 0,
                       usingSpringWithDamping: 0.7,
                       initialSpringVelocity: 0.5,
                       options: [.curveEaseInOut],
                       animations: {
            self.imageBackView.transform = .identity
            self.imageBackView.alpha = 1
        })
        
        UIView.animate(withDuration: 0.5,
                       delay: 0.3,
                       options: [.curveEaseInOut],
                       animations: {
            self.nameLabel.alpha = 1
            self.nameLabel.transform = .identity
        })
        
        UIView.animate(withDuration: 0.5,
                       delay: 0.4,
                       options: [.curveEaseInOut],
                       animations: {
            self.emailLabel.alpha = 1
            self.emailLabel.transform = .identity
        })
        
        UIView.animate(withDuration: 0.5,
                       delay: 0.5,
                       options: [.curveEaseInOut],
                       animations: {
            self.logoutButton.alpha = 1
            self.logoutButton.transform = .identity
        })
    }
    
    // MARK: - Actions
    @objc func loggoutButtonTap() {
        UserDefaults.standard.removeObject(forKey: "username")
        UserDefaults.standard.removeObject(forKey: "email")
        let loginVC = LoginViewController()
        navigationController?.pushViewController(loginVC, animated: true)
        UIApplication.shared.windows.first?.rootViewController = UINavigationController(rootViewController: loginVC)
    }
    
    @objc func imageTapped() {
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        present(picker, animated: true, completion: nil)
    }
    
    // MARK: - Image Picker Delegate
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        picker.dismiss(animated: true, completion: nil)
        var selectedImage: UIImage?
        
        if let editedImage = info[.editedImage] as? UIImage {
            selectedImage = editedImage
        } else if let originalImage = info[.originalImage] as? UIImage {
            selectedImage = originalImage
        }
        
        if let image = selectedImage {
            profileImage.image = image
            if let imageData = image.jpegData(compressionQuality: 0.8) {
                _ = CoreDataManager.shared.imageSave(image: imageData, context: context)
                print("image saved")
            } else {
                print("image not inserted")
            }
        }
    }
}
