//
//  FilmCell.swift
//  Final
//
//  Created by Сая Смакова on 17.12.2026.
//

import UIKit
import Kingfisher

final class FilmCell: UICollectionViewCell {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var yearLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()

        posterImageView.layer.cornerRadius = 10
        posterImageView.clipsToBounds = true
        posterImageView.contentMode = .scaleAspectFill

        titleLabel.textColor = UIColor(hex: "#263D32")
        titleLabel.font = .systemFont(ofSize: 14, weight: .semibold) //название
        titleLabel.numberOfLines = 2

        yearLabel.textColor = UIColor(hex: "#7A8078")
        yearLabel.font = .systemFont(ofSize: 14, weight: .regular) //год
    }

    func configure(with film: Film) {
        titleLabel.text = film.title
        yearLabel.text = film.release_date

        guard let url = URL(string: film.movie_banner) else {
            posterImageView.image = UIImage(systemName: "photo")
            return
        }

        posterImageView.kf.setImage(
            with: url,
            placeholder: UIImage(systemName: "photo")
        )
    }
}
