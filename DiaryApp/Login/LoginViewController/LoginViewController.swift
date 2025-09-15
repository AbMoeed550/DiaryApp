//
//  LoginViewController.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 30/06/2025.
//

import UIKit

class LoginViewController: UIViewController {
    
    private let context = PersistanceContainer.shared.context
    private let viewModel = LoginViewModel()
    private let loginImage =  GenericImage(image: UIImage(named: "3"), contentMode: .scaleAspectFit)
    private let welcomeLabel = GenericLabel(text: "Welcome", textColor: .black, fontSize: 30, fontWeight: .bold)
    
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
    
    private let loginButton = GenericButton(title: "Login", titleColor: .white, backgroundColor: .systemBrown, fontSize: 20, cornerRadius: 20)
    private let leafImage = GenericImage(image: UIImage(named: "4"), contentMode: .scaleAspectFit)
    private let alreadyAccountLabel = GenericLabel(text: "Dont have an account? ", textColor: .black, fontWeight: .regular)
    private let signupLink = GenericButton(title: "Sign up ", titleColor: .black, backgroundColor: .clear, fontWieght: .regular)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        disableButton()
        emailTextField.delegate = self
        passwordTextField.delegate = self
    }
    
    private func setupView() {
        view.backgroundColor = .white
        view.addSubview(loginImage)
        view.addSubview(welcomeLabel)
        view.addSubview(emailTextField)
        view.addSubview(passwordTextField)
        view.addSubview(loginButton)
        view.addSubview(leafImage)
        view.addSubview(alreadyAccountLabel)
        view.addSubview(signupLink)
        
        NSLayoutConstraint.activate([
            loginImage.topAnchor.constraint(equalTo: view.topAnchor, constant: 70),
            loginImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginImage.widthAnchor.constraint(equalToConstant: 300),
            loginImage.heightAnchor.constraint(equalToConstant: 200),
            
            welcomeLabel.topAnchor.constraint(equalTo: loginImage.bottomAnchor, constant: 10),
            welcomeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            emailTextField.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 20),
            emailTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            emailTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            emailTextField.heightAnchor.constraint(equalToConstant: 50),
            
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 20),
            passwordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            passwordTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            passwordTextField.heightAnchor.constraint(equalToConstant: 50),
            
            loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 20),
            loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            loginButton.heightAnchor.constraint(equalToConstant: 60),
            
            leafImage.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 20),
            leafImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            leafImage.widthAnchor.constraint(equalToConstant: 100),
            leafImage.heightAnchor.constraint(equalToConstant: 100),
            
            alreadyAccountLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            alreadyAccountLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -22),
            
            signupLink.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -34),
            signupLink.leadingAnchor.constraint(equalTo: alreadyAccountLabel.trailingAnchor),
        ])
        
        loginButton.addTarget(self, action: #selector(loginButtonTap), for: .touchUpInside)
        signupLink.addTarget(self, action: #selector(signupLinkTap), for: .touchUpInside)
    }
    
    private func showAlert(_ message: String) {
        let alert = UIAlertController(title: "Validation Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    @objc func textFieldValueChanged() {
        let email = emailTextField.text ?? ""
        let password = passwordTextField.text ?? ""
        let userInput = Users(email: email, password: password, name: "", id: UUID())
        let (isValid, _) = viewModel.validateUser(userInput)
        if isValid {
            self.enableButton()
        } else {
            self.disableButton()
        }
    }
    
    @objc func loginButtonTap() {
        let email = emailTextField.text ?? ""
        let password = passwordTextField.text ?? ""
        
        if let existingUser = CoreDataManager.shared.loginUser(email: email, password: password, context: context) {
            print("Welcome, \(existingUser.name ?? "")")
            UserDefaults.standard.set(existingUser.name, forKey: "username")
            UserDefaults.standard.set(existingUser.email, forKey: "email")
            
            // Add smooth animation before transition
            UIView.animate(withDuration: 0.3, animations: {
                self.view.alpha = 0
                self.view.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
            }) { _ in
                let tabVc = TabBarViewController()
                let navController = UINavigationController(rootViewController: tabVc)
                
                if let window = UIApplication.shared.windows.first {
                    window.rootViewController = navController
                    window.makeKeyAndVisible()
                    
                    let transition = CATransition()
                    transition.type = .fade
                    transition.duration = 0.3
                    window.layer.add(transition, forKey: kCATransition)
                }
            }
        } else {
            showAlert("Invalid email or password, try again.")
        }
        
        emailTextField.text = ""
        passwordTextField.text = ""
    }
    
    @objc func signupLinkTap() {
        let signupVc = SignupViewController()
        navigationController?.pushViewController(signupVc, animated: true)
    }
    
    private func enableButton() {
        loginButton.alpha = 1
        loginButton.isUserInteractionEnabled = true
    }
    
    private func disableButton() {
        loginButton.alpha = 0.4
        loginButton.isUserInteractionEnabled = false
    }
}

extension LoginViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
