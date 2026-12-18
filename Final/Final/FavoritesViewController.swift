//
//  FavoritesViewController.swift
//  Final
//
//  Created by Сая Смакова on 17.12.2026.
//




import UIKit

final class FavoritesViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var collectionView: UICollectionView!
    @IBOutlet private weak var emptyLabel: UILabel!

    // MARK: - Properties

    private var favoriteFilms: [Film] = []

    // MARK: - Navigation Buttons

    @IBAction private func discoverButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.discover, from: self)
    }

    @IBAction private func filmsButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.films, from: self)
    }

    @IBAction private func favoritesButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.favorites, from: self)
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(hex: "#F7F4ED")

        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear

        emptyLabel.text = "No Favorites Yet"
        emptyLabel.textColor = UIColor(hex: "#7A8078")
        emptyLabel.textAlignment = .center
        emptyLabel.numberOfLines = 0

        collectionView.isHidden = true
        emptyLabel.isHidden = false
    }

    // Refresh favorites whenever the page appears

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        favoriteFilms = FavoritesManager.shared.favorites

        collectionView.reloadData()
        updateEmptyState()
    }

    // MARK: - Empty State

    private func updateEmptyState() {
        let isEmpty = favoriteFilms.isEmpty

        emptyLabel.isHidden = !isEmpty
        collectionView.isHidden = isEmpty
    }
}

// MARK: - Collection View

extension FavoritesViewController:
    UICollectionViewDataSource,
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return favoriteFilms.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "FilmCell",
            for: indexPath
        ) as? FilmCell else {
            return UICollectionViewCell()
        }

        let film = favoriteFilms[indexPath.item]
        cell.configure(with: film)

        return cell
    }

    // Open selected film details

    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        let selectedFilm = favoriteFilms[indexPath.item]

        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        guard let detailVC = storyboard.instantiateViewController(
            withIdentifier: "FilmDetailViewController"
        ) as? FilmDetailViewController else {
            print("Cannot open Film Detail")
            return
        }

        detailVC.film = selectedFilm

        navigationController?.pushViewController(
            detailVC,
            animated: true
        )
    }

    // Two columns

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let spacing: CGFloat = 12
        let totalSpacing = spacing * 3
        let width = (collectionView.bounds.width - totalSpacing) / 2

        return CGSize(width: width, height: 245)
    }
}

