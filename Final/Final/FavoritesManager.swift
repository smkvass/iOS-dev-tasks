//
//  FavoritesManager.swift
//  Final
//
//  Created by Сая Смакова on 17.12.2026.
//




import Foundation

final class FavoritesManager {

    static let shared = FavoritesManager()

    private(set) var favorites: [Film] = []

    private init() {}

    func toggleFavorite(_ film: Film) {
        if favorites.contains(where: { $0.id == film.id }) {
            favorites.removeAll { $0.id == film.id }
        } else {
            favorites.append(film)
        }
    }

    func isFavorite(_ film: Film) -> Bool {
        favorites.contains { $0.id == film.id }
    }
}


