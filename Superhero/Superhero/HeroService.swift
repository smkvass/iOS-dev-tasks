//
//  HeroService.swift
//  Superhero
//
//  Created by Сая Смакова on 25.11.2026.
//

import Foundation

class HeroService {

    static let shared = HeroService()

    private let urlString =
    "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json"

    func fetchHeroes(completion: @escaping (Result<[Hero], Error>) -> Void) {

        guard let url = URL(string: urlString) else {
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(
                    domain: "No data",
                    code: -1
                )))
                return
            }

            do {
                let heroes = try JSONDecoder().decode(
                    [Hero].self,
                    from: data
                )

                completion(.success(heroes))

            } catch {
                completion(.failure(error))
            }

        }.resume()
    }
}

