//
//  RatingManager.swift
//  Final
//
//  Created by Сая Смакова on 18.12.2026.
//

import Foundation

final class RatingManager {
    static let shared = RatingManager()

    private var ratings: [String: Int] = [:]

    private init() {}

    func saveRating(_ rating: Int, for film: Film) {
        ratings[film.id] = rating
    }

    func getRating(for film: Film) -> Int? {
        return ratings[film.id]
    }
}
