//
//  LoginViewController.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 27/06/2025.
//

import UIKit

class SignupViewController: UIViewController {
    
    private let context = PersistanceContainer.shared.context
    private let viewmodel = SignupViewModel()
    private let SignupImage =  GenericImage(image: UIImage(named: "2"), contentMode: .scaleAspectFit)
    private let createAccountLabel = GenericLabel(text: "Create Your Account", textColor: .black, fontSize: 30, fontWeight: .bold)
    private let descriptionLabel =  GenericLabel(text: "Start capturing your memories today!", textColor: .black, fontSize: 17 ,fontWeight: .regular)
    
    private let nameTextField: UITextField = {
        let textField = GenericTextField(placeholder: "Enter your name", textColor: .black, borderStyle: .roundedRect)
        textField.layer.borderColor = UIColor.black.cgColor
        textField.layer.borderWidth = 1.0
        textField.addTarget(self, action: #selector(textFieldValueChanged), for: .editingChanged)
        return textField
    }()
    
    private let emailTextField: UITextField = {
        let textField = GenericTextField(placeholder: "Enter your email", textColor: .black, borderStyle: .roundedRect)
        textField.layer.borderColor = UIColor.black.cgColor
        textField.layer.borderWidth = 1.0
        textField.addTarget(self, action: #selector(textFieldValueChanged), for: .editingChanged)
        return textField
    }()
    
    private let passwordTextField: UITextField = {
        let textField = GenericTextField(placeholder: "Enter your password", textColor: .black, borderStyle: .roundedRect)
        textField.isSecureTextEntry = true
        textField.layer.borderColor = UIColor.black.cgColor
        textField.layer.borderWidth = 1.0
        textField.addTarget(self, action: #selector(textFieldValueChanged), for: .editingChanged)
        return textField
    }()
    
    private let registerButton = GenericButton(title: "Register", titleColor: .white, backgroundColor: .systemBrown, fontSize: 20, cornerRadius: 20)
    private let leafImage = GenericImage(image: UIImage(named: "4"), contentMode: .scaleAspectFit)
    private let alreadyAccountLabel = GenericLabel(text: "Already have an account? ", textColor: .black, fontWeight: .regular)
    private let loginHereLink = GenericButton(title: "Login ", titleColor: .black, backgroundColor: .clear, fontWieght: .regular)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.setNavigationBarHidden(true, animated: false)
        setupView()
        disableRegisterButton()
        nameTextField.delegate = self
        emailTextField.delegate = self
        passwordTextField.delegate = self
    }
    
    // MARK: - Setup UI
    private func setupView(){
        view.backgroundColor = .white
        view.addSubview(SignupImage)
        view.addSubview(createAccountLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(nameTextField)
        view.addSubview(emailTextField)
        view.addSubview(passwordTextField)
        view.addSubview(registerButton)
        view.addSubview(leafImage)
        view.addSubview(alreadyAccountLabel)
        view.addSubview(loginHereLink)
        
        NSLayoutConstraint.activate([
            SignupImage.topAnchor.constraint(equalTo: view.topAnchor, constant: 70),
            SignupImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            SignupImage.widthAnchor.constraint(equalToConstant: 300),
            SignupImage.heightAnchor.constraint(equalToConstant: 200),
            
            createAccountLabel.topAnchor.constraint(equalTo: SignupImage.bottomAnchor, constant: 10),
            createAccountLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            descriptionLabel.topAnchor.constraint(equalTo: createAccountLabel.bottomAnchor),
            descriptionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            nameTextField.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 30),
            nameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            nameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            nameTextField.heightAnchor.constraint(equalToConstant: 50),
            
            emailTextField.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 20),
            emailTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            emailTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            emailTextField.heightAnchor.constraint(equalToConstant: 50),
            
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 20),
            passwordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            passwordTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            passwordTextField.heightAnchor.constraint(equalToConstant: 50),
            
            registerButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 20),
            registerButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            registerButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            registerButton.heightAnchor.constraint(equalToConstant: 60),
            
            leafImage.topAnchor.constraint(equalTo: registerButton.bottomAnchor, constant: 10),
            leafImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            leafImage.heightAnchor.constraint(equalToConstant: 100),
            leafImage.widthAnchor.constraint(equalToConstant: 100),
            
            alreadyAccountLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            alreadyAccountLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -22),
            
            loginHereLink.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -34),
            loginHereLink.leadingAnchor.constraint(equalTo: alreadyAccountLabel.trailingAnchor),
        ])
        
        registerButton.addTarget(self, action: #selector(registerButtonTap), for: .touchUpInside)
        loginHereLink.addTarget(self, action: #selector(loginhereLinkTap), for: .touchUpInside)
    }
    
    // MARK: - Helpers
    private func showAlert(_ message: String){
        let alert = UIAlertController(title: "Validation Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert,animated: true)
    }
    
    private func disableRegisterButton(){
        registerButton.alpha = 0.4
        registerButton.isUserInteractionEnabled = false
    }
    
    private func enableRegisterButton(){
        registerButton.alpha = 1
        registerButton.isUserInteractionEnabled = true
    }
    
    @objc func textFieldValueChanged(){
        let name = nameTextField.text ?? ""
        let email = emailTextField.text ?? ""
        let password = passwordTextField.text ?? ""
        let userInput = Users(email: email, password: password, name: name, id: UUID())
        let (isValid, _) = viewmodel.validateUser(userInput)
        if isValid {
            enableRegisterButton()
        } else {
            disableRegisterButton()
        }
    }
    
    // MARK: - Animation + Registration
    @objc func registerButtonTap() {
        // Animate button for feedback
        UIView.animate(withDuration: 0.1,
                       animations: {
                           self.registerButton.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
                       }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.registerButton.transform = .identity
            }
        }
        
        // Register logic after slight delay for animation
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            let name = self.nameTextField.text ?? ""
            let email = self.emailTextField.text ?? ""
            let password = self.passwordTextField.text ?? ""
            
            if let newUser = CoreDataManager.shared.registerUser(name: name, email: email, password: password, context: self.context) {
                print("User Registered: \(newUser.name ?? "")")
                
                // Success animation: fade screen out
                UIView.animate(withDuration: 0.3, animations: {
                    self.view.alpha = 0
                }) { _ in
                    self.navigationController?.popViewController(animated: true)
                }
            } else {
                self.showAlert("An account with this email already exists.")
            }
        }
    }
    
    @objc func loginhereLinkTap(){
        navigationController?.popViewController(animated: true)
    }
}

extension SignupViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
