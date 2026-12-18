//
//  FilmsViewController.swift
//  Final
//
//  Created by Сая Смакова on 17.12.2026.
//



import UIKit

final class FilmsViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var filterButton: UIButton!
    @IBOutlet private weak var sortButton: UIButton!
    @IBOutlet private weak var collectionView: UICollectionView!
    @IBOutlet private weak var searchBar: UISearchBar!
    @IBOutlet private weak var loadingIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var errorLabel: UILabel!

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

    // MARK: - Properties

    private let filmService = FilmService()
    private var films: [Film] = []
    private var selectedFilm: Film?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(hex: "#F7F4ED")
        navigationItem.hidesBackButton = true

        setupButtons()
        setupCollectionView()
        setupSearchBar()
        loadFilms()
        setupLoadingState()
    }

    // MARK: - Detail Navigation

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showFilmDetails",
           let destination = segue.destination as? FilmDetailViewController {
            destination.film = selectedFilm
        }
    }

    // MARK: - Button Setup

    private func setupButtons() {

        filterButton.configuration = nil
        sortButton.configuration = nil

        filterButton.setTitle("By Alphabet", for: .normal)
        sortButton.setTitle("Release Year", for: .normal)

        let buttons: [UIButton] = [filterButton, sortButton]

        for button in buttons {
            button.setTitleColor(
                UIColor(hex: "#263D32"),
                for: .normal
            )

            button.backgroundColor = UIColor(hex: "#E8DFCF")
            button.titleLabel?.font = .systemFont(
                ofSize: 14,
                weight: .regular
            )

            button.layer.cornerRadius = 14
            button.clipsToBounds = true
        }

        setupAlphabetMenu()
        setupYearMenu()
    }

    // MARK: - Alphabet Menu

    private func setupAlphabetMenu() {

        let ascending = UIAction(title: "A → Z") { [weak self] _ in
            guard let self = self else { return }

            self.films.sort {
                $0.title.localizedCaseInsensitiveCompare($1.title)
                    == .orderedAscending
            }

            self.collectionView.reloadData()
        }

        let descending = UIAction(title: "Z → A") { [weak self] _ in
            guard let self = self else { return }

            self.films.sort {
                $0.title.localizedCaseInsensitiveCompare($1.title)
                    == .orderedDescending
            }

            self.collectionView.reloadData()
        }

        filterButton.menu = UIMenu(children: [
            ascending,
            descending
        ])

        filterButton.showsMenuAsPrimaryAction = true
    }

    // MARK: - Year Menu

    private func setupYearMenu() {

        let newest = UIAction(title: "Newest First") { [weak self] _ in
            guard let self = self else { return }

            self.films.sort {
                (Int($0.release_date) ?? 0) >
                (Int($1.release_date) ?? 0)
            }

            self.collectionView.reloadData()
        }

        let oldest = UIAction(title: "Oldest First") { [weak self] _ in
            guard let self = self else { return }

            self.films.sort {
                (Int($0.release_date) ?? 0) <
                (Int($1.release_date) ?? 0)
            }

            self.collectionView.reloadData()
        }

        sortButton.menu = UIMenu(children: [
            newest,
            oldest
        ])

        sortButton.showsMenuAsPrimaryAction = true
    }

    // MARK: - Search Bar Setup

    private func setupSearchBar() {

        searchBar.searchBarStyle = .minimal
        searchBar.backgroundImage = UIImage()
        searchBar.backgroundColor = .clear

        searchBar.searchTextField.backgroundColor =
            UIColor(hex: "#E8DFCF")

        searchBar.searchTextField.font = .systemFont(
            ofSize: 14,
            weight: .regular
        )

        searchBar.searchTextField.textColor =
            UIColor(hex: "#263D32")

        searchBar.searchTextField.layer.cornerRadius = 18
        searchBar.searchTextField.clipsToBounds = true
    }

    // MARK: - Collection View Setup

    private func setupCollectionView() {

        collectionView.backgroundColor = UIColor(hex: "#F7F4ED")
        collectionView.delegate = self
        collectionView.dataSource = self

        if let layout = collectionView.collectionViewLayout
            as? UICollectionViewFlowLayout {

            layout.scrollDirection = .vertical
            layout.estimatedItemSize = .zero
            layout.minimumInteritemSpacing = 16
            layout.minimumLineSpacing = 20

            layout.sectionInset = UIEdgeInsets(
                top: 10,
                left: 0,
                bottom: 10,
                right: 0
            )
        }
    }
    
    private func setupLoadingState() {
        loadingIndicator.color = UIColor(hex: "#263D32")
        loadingIndicator.hidesWhenStopped = true

        errorLabel.text = "Unable to load films. Please try again."
        errorLabel.textColor = UIColor(hex: "#6B5B45")
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0

        errorLabel.isHidden = true
        collectionView.isHidden = true

        loadingIndicator.startAnimating()
    }

    // MARK: - API

    private func loadFilms() {
        filmService.fetchFilms { [weak self] films in

            DispatchQueue.main.async {
                guard let self = self else { return }

                self.loadingIndicator.stopAnimating()

                guard let films = films else {
                    self.collectionView.isHidden = true
                    self.errorLabel.isHidden = false
                    return
                }

                self.films = films
                self.errorLabel.isHidden = true
                self.collectionView.isHidden = false
                self.collectionView.reloadData()
            }
        }
    }
}

// MARK: - Collection View

extension FilmsViewController:
    UICollectionViewDataSource,
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return films.count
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

        let film = films[indexPath.item]
        cell.configure(with: film)

        return cell
    }

    // MARK: - Film Details Selection

    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {

        selectedFilm = films[indexPath.item]

        performSegue(
            withIdentifier: "showFilmDetails",
            sender: self
        )
    }

    // MARK: - Cell Size

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let spacing: CGFloat = 16
        let width = (collectionView.bounds.width - spacing) / 2

        return CGSize(width: width, height: 240)
    }

    // MARK: - Section Insets

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        insetForSectionAt section: Int
    ) -> UIEdgeInsets {

        return UIEdgeInsets(
            top: 10,
            left: 0,
            bottom: 10,
            right: 0
        )
    }

    // MARK: - Spacing

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumInteritemSpacingForSectionAt section: Int
    ) -> CGFloat {
        return 16
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumLineSpacingForSectionAt section: Int
    ) -> CGFloat {
        return 20
    }
}
