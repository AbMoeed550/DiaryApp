//
//  TabBarViewController.swift
//  DiaryApp
//
//  Created by Abdul Moeed on 01/07/2025.
//

import UIKit

class TabBarViewController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        customizeTabBar()
    }
    
    private func setupTabs(){
        let home = createNav(with: UIImage(systemName: "house.fill"), ViewController: HomeViewController())
        let calender = createNav(with: UIImage(systemName: "calendar"), ViewController: RecordViewController())
        let profile = createNav(with: UIImage(systemName: "person.circle"), ViewController: ProfileViewController())
        setViewControllers([home, calender, profile],animated: true)
    }
    private func createNav(with image: UIImage?, ViewController: UIViewController) -> UINavigationController {
        let nav = UINavigationController(rootViewController: ViewController)
        nav.setNavigationBarHidden(true, animated: true)
        nav.tabBarItem.image = image
        return nav
    }
    private func customizeTabBar(){
        tabBar.tintColor = .systemBrown
        tabBar.unselectedItemTintColor = .gray
        tabBar.backgroundColor = .white
        tabBar.layer.cornerRadius = 30
        tabBar.layer.shadowColor = UIColor.black.cgColor
        tabBar.layer.shadowOpacity = 0.1
        tabBar.layer.shadowOffset = CGSize(width: 0, height: -6)
        tabBar.layer.shadowRadius = 2
    }
}
