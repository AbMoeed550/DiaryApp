//
//  SplashScreenViewController.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 25/06/2025.
//

import UIKit

class OnBoardingScreen: UIViewController {
    
    private let onBoadringBoldLabel: UILabel = {
        let label = GenericLabel(text: "Never miss \n a memory",
                                 textColor: .black,
                                 fontSize: 30,
                                 fontWeight: .bold)
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let onBoardingImage = GenericImage(image: UIImage(named: "1"),
                                               contentMode: .scaleAspectFit)
    
    private let onboardingRegularLabel: UILabel = {
        let label = GenericLabel(text: "Set gentle reminders to capture\n your thoughts and build a daily\n journaling habit.",
                                 textColor: .black,
                                 fontSize: 15,
                                 fontWeight: .regular)
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let getStartedButton = GenericButton(title: "Get Started",
                                                 titleColor: .white,
                                                 backgroundColor: .systemBrown,
                                                 fontSize: 20,
                                                 cornerRadius: 20)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
    
    // MARK: - Setup UI
    private func setupView() {
        view.backgroundColor = .white
        view.addSubview(onBoadringBoldLabel)
        view.addSubview(onBoardingImage)
        view.addSubview(onboardingRegularLabel)
        view.addSubview(getStartedButton)
        
        NSLayoutConstraint.activate([
            onBoadringBoldLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 130),
            onBoadringBoldLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            onBoardingImage.topAnchor.constraint(equalTo: onBoadringBoldLabel.bottomAnchor, constant: 20),
            onBoardingImage.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 20),
            onBoardingImage.widthAnchor.constraint(equalToConstant: 300),
            onBoardingImage.heightAnchor.constraint(equalToConstant: 300),
            
            onboardingRegularLabel.topAnchor.constraint(equalTo: onBoardingImage.bottomAnchor, constant: -25),
            onboardingRegularLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            getStartedButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            getStartedButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            getStartedButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            getStartedButton.heightAnchor.constraint(equalToConstant: 60),
        ])
        
        getStartedButton.addTarget(self,
                                   action: #selector(moveToLoginPage),
                                   for: .touchUpInside)
    }
    
    // MARK: - Navigation with Animation
    @objc private func moveToLoginPage() {
        UIView.animate(withDuration: 0.3, animations: {
            // Smooth fade-out with zoom
            self.view.alpha = 0
            self.view.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
        }) { _ in
            // Save onboarding completion
            UserDefaults.standard.set(true, forKey: "hasSeenOnboarding")
            
            let loginVC = LoginViewController()
            let navController = UINavigationController(rootViewController: loginVC)
            
            // Smooth fade transition for root change
            if let window = UIApplication.shared.windows.first {
                window.rootViewController = navController
                window.makeKeyAndVisible()
                
                let transition = CATransition()
                transition.type = .fade
                transition.duration = 0.3
                window.layer.add(transition, forKey: kCATransition)
            }
        }
    }
}
#Preview{
    OnBoardingScreen()
}
