//

//  HeroDetailViewController.swift

//  Superhero

//

//  Created by Сая Смакова on 25.11.2026.

//


import UIKit

class HeroDetailViewController: UIViewController {

    @IBOutlet weak var heroImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var statsTextView: UITextView!
    @IBOutlet weak var appearanceTextView: UITextView!
    @IBOutlet weak var biographyTextView: UITextView!

    var hero: Hero!

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Hero Details"

        displayHero()
        loadHeroImage()
        
    }

    private func displayHero() {
        nameLabel.text = hero.name

        // Power Stats
        statsTextView.text = """
        Intelligence: \(clean(hero.powerstats.intelligence))
        Strength: \(clean(hero.powerstats.strength))
        Speed: \(clean(hero.powerstats.speed))
        Durability: \(clean(hero.powerstats.durability))
        Power: \(clean(hero.powerstats.power))
        Combat: \(clean(hero.powerstats.combat))
        """

        // Appearance
        appearanceTextView.text = """
        Gender: \(clean(hero.appearance.gender))
        Race: \(clean(hero.appearance.race))
        Height: \(clean(hero.appearance.height?.first))
        Weight: \(clean(hero.appearance.weight?.first))
        Eye Color: \(clean(hero.appearance.eyeColor))
        Hair Color: \(clean(hero.appearance.hairColor))
        """

        // Biography
        biographyTextView.text = """
        Full Name: \(clean(hero.biography.fullName))
        Publisher: \(clean(hero.biography.publisher))
        Alignment: \(clean(hero.biography.alignment))
        Place of Birth: \(clean(hero.biography.placeOfBirth))
        """
    }

    // For text values
    private func clean(_ value: String?) -> String {
        guard let value = value,
              !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              value != "-" else {
            return "Unknown"
        }

        return value
    }

    // For number values
    private func clean(_ value: Int?) -> String {
        guard let value = value else {
            return "Unknown"
        }

        return String(value)
    }

    private func loadHeroImage() {
        heroImageView.image = UIImage(
            systemName: "person.crop.square"
        )

        guard let url = URL(string: hero.images.md) else {
            return
        }

        URLSession.shared.dataTask(with: url) {
            [weak self] data, response, error in

            guard let data = data,
                  let image = UIImage(data: data) else {
                return
            }

            DispatchQueue.main.async {
                self?.heroImageView.image = image
            }

        }.resume()
    }
}
