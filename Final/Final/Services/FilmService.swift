//
//  FilmService.swift
//  Final
//
//  Created by Сая Смакова on 16.12.2026.
//

import Foundation

final class FilmService {

    // MARK: - Fetch Films

    func fetchFilms(completion: @escaping ([Film]?) -> Void) {

        guard let url = URL(
            string: "https://ghibliapi.vercel.app/films"
        ) else {
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            guard let data = data, error == nil else {
                completion(nil)
                return
            }

            do {
                let films = try JSONDecoder().decode(
                    [Film].self,
                    from: data
                )

                completion(films)

            } catch {
                print("Decoding error:", error)
                completion(nil)
            }

        }.resume()
    }
}

