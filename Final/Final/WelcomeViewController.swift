//
//  ViewController.swift
//  Final
//
//  Created by Сая Смакова on 15.12.2026.
//


import UIKit

final class WelcomeViewController: UIViewController {

    // MARK: - Lifecycle
    @IBOutlet private weak var journalBackgroundView: UIView!
    @IBOutlet private weak var welcomeCardView: UIView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor(hex: "#263D32")
        
        journalBackgroundView.backgroundColor = UIColor(hex: "#F4F4ED")
        journalBackgroundView.layer.cornerRadius = 12
        journalBackgroundView.clipsToBounds = true
        
        welcomeCardView.backgroundColor = UIColor(hex: "#F7F4ED")
        welcomeCardView.layer.cornerRadius = 28
        welcomeCardView.clipsToBounds = true
    }

    // MARK: - Actions
}


