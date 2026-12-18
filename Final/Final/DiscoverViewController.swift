//
//  DiscoverViewController.swift
//  Final
//
//  Created by Сая Смакова on 16.12.2026.
//


import UIKit

final class DiscoverViewController: UIViewController {

    @IBOutlet private weak var searchBar: UISearchBar!
    @IBOutlet private weak var featuredFilmView: UIView!
    @IBOutlet private weak var featuredInfoView: UIView!
    @IBOutlet private weak var exploreInfoView: UIView!
    @IBOutlet private weak var moviesStackView: UIStackView!
    @IBOutlet private weak var contentView: UIView!
    
    
    @IBAction private func discoverButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.discover, from: self)
    }

    @IBAction private func filmsButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.films, from: self)
    }

    @IBAction private func favoritesButtonTapped(_ sender: UIButton) {
        MainNavigation.open(.favorites, from: self)
    }

    // MARK: - Properties

    private let filmService = FilmService()
    private var films: [Film] = []
    private var selectedFilm: Film?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(hex: "#F7F4ED")
        navigationItem.hidesBackButton = true

        searchBar.searchBarStyle = .minimal
        searchBar.backgroundImage = UIImage()
        searchBar.backgroundColor = .clear
        searchBar.searchTextField.backgroundColor = UIColor(hex: "#E8DFCF")
        searchBar.searchTextField.font = UIFont.systemFont(
            ofSize: 14,
            weight: .regular
        )
        searchBar.searchTextField.textColor = UIColor(hex: "#263D32")
        searchBar.searchTextField.layer.cornerRadius = 18
        searchBar.searchTextField.clipsToBounds = true

        featuredFilmView.layer.cornerRadius = 20
        featuredFilmView.clipsToBounds = true
        featuredInfoView.layer.cornerRadius = 20
        exploreInfoView.layer.cornerRadius = 10
        contentView.backgroundColor = UIColor(hex: "#F7F4ED")

        loadFilms()
    }

    // MARK: - Navigation

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDiscoverFilmDetails",
           let destination = segue.destination as? FilmDetailViewController {
            destination.film = selectedFilm
        }
    }

    private func openFilm(_ film: Film) {
        selectedFilm = film
        performSegue(
            withIdentifier: "showDiscoverFilmDetails",
            sender: self
        )
    }

    // MARK: - API

    private func loadFilms() {
        filmService.fetchFilms { [weak self] films in
            guard let films = films else {
                print("Failed to load films")
                return
            }

            DispatchQueue.main.async {
                guard let self = self else { return }

                self.films = films

                for film in films.prefix(3) {
                    let card = self.createMovieCard(for: film)
                    self.moviesStackView.addArrangedSubview(card)
                }
            }
        }
    }

    // MARK: - Movie Cards

    private func createMovieCard(for film: Film) -> UIView {
        let cardView = UIView()
        cardView.backgroundColor = .clear

        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12

        let titleLabel = UILabel()
        titleLabel.text = film.title
        titleLabel.font = .systemFont(ofSize: 12, weight: .semibold)
        titleLabel.textColor = UIColor(hex: "#263D32")
        titleLabel.numberOfLines = 2

        let yearLabel = UILabel()
        yearLabel.text = film.release_date
        yearLabel.font = .systemFont(ofSize: 11)
        yearLabel.textColor = UIColor(hex: "#7A8078")

        let cardStack = UIStackView(arrangedSubviews: [
            imageView,
            titleLabel,
            yearLabel
        ])

        cardStack.axis = .vertical
        cardStack.spacing = 5
        cardStack.translatesAutoresizingMaskIntoConstraints = false

        cardView.addSubview(cardStack)

        NSLayoutConstraint.activate([
            cardStack.topAnchor.constraint(equalTo: cardView.topAnchor),
            cardStack.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            cardStack.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            cardStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 115)
        ])

        // Make the entire card clickable
        let cardButton = UIButton(type: .custom)
        cardButton.backgroundColor = .clear
        cardButton.translatesAutoresizingMaskIntoConstraints = false
        cardButton.addAction(
            UIAction { [weak self] _ in
                self?.openFilm(film)
            },
            for: .touchUpInside
        )

        cardView.addSubview(cardButton)

        NSLayoutConstraint.activate([
            cardButton.topAnchor.constraint(equalTo: cardView.topAnchor),
            cardButton.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            cardButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            cardButton.bottomAnchor.constraint(equalTo: cardView.bottomAnchor)
        ])

        // Load movie banner
        if let imageURL = URL(string: film.movie_banner) {
            URLSession.shared.dataTask(with: imageURL) { data, _, _ in
                guard let data = data,
                      let image = UIImage(data: data) else {
                    return
                }

                DispatchQueue.main.async {
                    imageView.image = image
                }
            }.resume()
        }

        return cardView
    }

    // MARK: - Actions

    @IBAction private func exploreFilmTapped(_ sender: UIButton) {
        guard let howlFilm = films.first(where: {
            $0.title.localizedCaseInsensitiveContains("Howl's Moving Castle")
        }) else {
            print("Howl's Moving Castle was not found")
            return
        }

        openFilm(howlFilm)
    }
}
