//
//  FilmDetailViewController.swift
//  Final
//
//  Created by Сая Смакова on 17.12.2026.
//


import UIKit

final class FilmDetailViewController: UIViewController {

    @IBOutlet private weak var bannerImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var yearLabel: UILabel!
    @IBOutlet private weak var runtimeLabel: UILabel!
    @IBOutlet private weak var descriptionLabel: UILabel!
    @IBOutlet private weak var directorLabel: UILabel!
    @IBOutlet private weak var favoriteButton: UIButton!
    @IBOutlet private weak var ratingLabel: UIButton!

    @IBAction private func discoverButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.discover, from: self)
    }

    @IBAction private func filmsButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.films, from: self)
    }

    @IBAction private func favoritesButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.favorites, from: self)
    }
    
    private func setupRatingButton() {
        ratingLabel.backgroundColor = UIColor(hex: "#E8DFCF")
        ratingLabel.setTitleColor(UIColor(hex: "#E8DFCF"), for: .normal)
        ratingLabel.titleLabel?.font = .systemFont(ofSize: 11, weight: .medium)
        ratingLabel.layer.cornerRadius = 10
        ratingLabel.clipsToBounds = true
    }

    var film: Film?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(hex: "#F7F4ED")
        navigationItem.hidesBackButton = false

        bannerImageView.contentMode = .scaleAspectFill
        bannerImageView.clipsToBounds = true

        updateFavoriteButton()
        displayFilm()
        setupRatingButton()
        updateRatingButton()
    }

    private func displayFilm() {
        guard let film = film else { return }

        titleLabel.text = film.title
        yearLabel.text = film.release_date
        runtimeLabel.text = "\(film.running_time) min"
        descriptionLabel.text = film.description
        directorLabel.text = film.director

        loadBanner(from: film.movie_banner)
    }

    private func loadBanner(from imageURL: String) {
        bannerImageView.image = UIImage(systemName: "photo")

        guard let url = URL(string: imageURL) else { return }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else {
                return
            }

            DispatchQueue.main.async {
                self?.bannerImageView.image = image
            }
        }.resume()
    }

    @IBAction private func favoriteTapped(_ sender: UIButton) {
        guard let film = film else { return }

        FavoritesManager.shared.toggleFavorite(film)
        updateFavoriteButton()
    }

    private func updateFavoriteButton() {
        guard let film = film else { return }

        let isLiked = FavoritesManager.shared.isFavorite(film)
        let imageName = isLiked ? "heart.fill" : "heart"

        favoriteButton.setImage(
            UIImage(systemName: imageName),
            for: .normal
        )

        favoriteButton.tintColor = UIColor(hex: "#263D32")
    }
    
    private func updateRatingButton() {
        guard let film = film else { return }

        if let rating = RatingManager.shared.getRating(for: film) {
            ratingLabel.setTitle("\(rating)/5", for: .normal)
        } else {
            ratingLabel.setTitle("Rate", for: .normal)
        }
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showRating",
           let destination = segue.destination as? RatingViewController {
            destination.delegate = self
            destination.film = film
        }
    }
}

extension FilmDetailViewController: RatingViewControllerDelegate {

    func didSubmitRating(_ rating: Int) {
        guard let film = film else { return }

        RatingManager.shared.saveRating(rating, for: film)
        updateRatingButton()
    }
}
