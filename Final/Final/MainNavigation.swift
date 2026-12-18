//
//  MainNavigation.swift
//  Final
//
//  Created by Сая Смакова on 17.12.2026.
//


import UIKit

final class MainNavigation {

    static func open(_ page: Page, from viewController: UIViewController) {

        guard let navigationController = viewController.navigationController else {
            return
        }

        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        let destination = storyboard.instantiateViewController(
            withIdentifier: page.rawValue
        )

        // Don't open the same page again
        if type(of: viewController) == type(of: destination) {
            return
        }

        // Switch to the selected main page
        UIView.transition(
            with: navigationController.view,
            duration: 0.3,
            options: .transitionCrossDissolve,
            animations: {
                navigationController.setViewControllers(
                    [destination],
                    animated: false
                )
            }
        )
    }

    enum Page: String {
        case discover = "DiscoverViewController"
        case films = "FilmsViewController"
        case favorites = "FavoritesViewController"
    }
}

