//
//  SearchViewController.swift
//  Final
//
//  Created by Сая Смакова on 17.12.2026.
//


import UIKit

final class SearchViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var searchBar: UISearchBar!
    @IBOutlet private weak var collectionView: UICollectionView!
    @IBOutlet private weak var resultsLabel: UILabel!
    @IBOutlet private weak var noResultsLabel: UILabel!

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
    private var allFilms: [Film] = []
    private var filteredFilms: [Film] = []
    private var selectedFilm: Film?
    private var hasActivatedSearch = false

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(hex: "#F7F4ED")
        navigationItem.hidesBackButton = false

        setupSearchBar()
        setupCollectionView()
        loadFilms()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        if !hasActivatedSearch {
            searchBar.text = ""
            searchFilms(for: "")
            searchBar.becomeFirstResponder()
            hasActivatedSearch = true
        }
    }

    // MARK: - Navigation

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showSearchFilmDetails",
           let destination = segue.destination as? FilmDetailViewController {
            destination.film = selectedFilm
        }
    }

    // MARK: - Search Bar Setup

    private func setupSearchBar() {

        searchBar.delegate = self
        searchBar.searchBarStyle = .minimal
        searchBar.backgroundImage = UIImage()
        searchBar.backgroundColor = .clear
        searchBar.placeholder = "Search Ghibli films..."

        searchBar.searchTextField.backgroundColor =
            UIColor(hex: "#E8DFCF")

        searchBar.searchTextField.textColor =
            UIColor(hex: "#263D32")

        searchBar.searchTextField.font = .systemFont(
            ofSize: 14,
            weight: .regular
        )

        searchBar.searchTextField.layer.cornerRadius = 18
        searchBar.searchTextField.clipsToBounds = true

        noResultsLabel.text = "No films found"
        noResultsLabel.textColor = UIColor(hex: "#7A8078")
        noResultsLabel.isHidden = true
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

    // MARK: - API

    private func loadFilms() {

        filmService.fetchFilms { [weak self] films in

            guard let films = films else {
                print("Failed to load films")
                return
            }

            DispatchQueue.main.async {
                self?.allFilms = films
                self?.filteredFilms = films
                self?.collectionView.reloadData()
                self?.updateResults()
            }
        }
    }

    // MARK: - Search Logic

    private func searchFilms(for query: String) {

        let text = query.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if text.isEmpty {
            filteredFilms = allFilms
        } else {
            filteredFilms = allFilms.filter {
                $0.title.localizedCaseInsensitiveContains(text)
            }
        }

        collectionView.reloadData()
        updateResults()
    }

    // MARK: - Results

    private func updateResults() {

        let hasResults = !filteredFilms.isEmpty

        noResultsLabel.isHidden = hasResults
        collectionView.isHidden = !hasResults

        if searchBar.text?.isEmpty == true {
            resultsLabel.text = "All Films"
        } else {
            resultsLabel.text = "Search Results"
        }
    }

    // MARK: - Popular Searches

    @IBAction private func popularSearchTapped(_ sender: UIButton) {

        guard let query = sender.accessibilityIdentifier,
              !query.isEmpty else {
            print("Search query is missing")
            return
        }

        print("Selected:", query)

        searchBar.text = query
        searchFilms(for: query)
        searchBar.resignFirstResponder()
    }
}

// MARK: - Search Bar Delegate

extension SearchViewController: UISearchBarDelegate {

    func searchBar(
        _ searchBar: UISearchBar,
        textDidChange searchText: String
    ) {
        searchFilms(for: searchText)
    }

    func searchBarSearchButtonClicked(
        _ searchBar: UISearchBar
    ) {
        searchBar.resignFirstResponder()
    }
}

// MARK: - Collection View

extension SearchViewController:
    UICollectionViewDataSource,
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return filteredFilms.count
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

        let film = filteredFilms[indexPath.item]
        cell.configure(with: film)

        return cell
    }

    // MARK: - Open Film Details

    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {

        selectedFilm = filteredFilms[indexPath.item]

        performSegue(
            withIdentifier: "showSearchFilmDetails",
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
