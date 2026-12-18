//
//  RatingViewController.swift
//  Final
//
//  Created by Сая Смакова on 18.12.2026.
//


import UIKit

protocol RatingViewControllerDelegate: AnyObject {
    func didSubmitRating(_ rating: Int)
}

final class RatingViewController: UIViewController {

    weak var delegate: RatingViewControllerDelegate?

    private var selectedRating = 0

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private var starButtons: [UIButton]!

    var film: Film?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(hex: "#F7F4ED")

        displayFilm()
        updateStars()
    }

    private func displayFilm() {
        guard let film = film else { return }

        guard let url = URL(string: film.movie_banner) else { return }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self?.posterImageView.image = image
            }
        }.resume()
    }

    @IBAction private func starTapped(_ sender: UIButton) {
        guard let index = starButtons.firstIndex(of: sender) else {
            return
        }

        selectedRating = index + 1
        updateStars()
    }

    private func updateStars() {
        for (index, button) in starButtons.enumerated() {
            let imageName = index < selectedRating ? "star.fill" : "star"
            button.setImage(UIImage(systemName: imageName), for: .normal)
        }
    }

    @IBAction private func submitTapped(_ sender: UIButton) {
        guard selectedRating > 0 else { return }

        delegate?.didSubmitRating(selectedRating)
        navigationController?.popViewController(animated: true)
    }
}
