
import UIKit

class HeroListViewController: UIViewController {

    var selectedHero: Hero?

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!

    private var heroes: [Hero] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Heroes"

        tableView.delegate = self
        tableView.dataSource = self

        activityIndicator.startAnimating()

        loadHeroes()
    }

    private func loadHeroes() {

        HeroService.shared.fetchHeroes { [weak self] result in

            DispatchQueue.main.async {

                guard let self = self else { return }

                self.activityIndicator.stopAnimating()
                self.activityIndicator.isHidden = true

                switch result {

                case .success(let heroes):
                    self.heroes = heroes
                    self.tableView.reloadData()

                case .failure(let error):
                    print("Error:", error.localizedDescription)

                    let alert = UIAlertController(
                        title: "Error",
                        message: "Could not load superheroes.",
                        preferredStyle: .alert
                    )

                    alert.addAction(UIAlertAction(
                        title: "OK",
                        style: .default
                    ))

                    self.present(alert, animated: true)
                }
            }
        }
    }

    // Pass selected hero to Detail Screen
    override func prepare(
        for segue: UIStoryboardSegue,
        sender: Any?
    ) {
        if segue.identifier == "showHeroDetail" {

            let destination = segue.destination
                as! HeroDetailViewController

            destination.hero = selectedHero
        }
    }
}

extension HeroListViewController:
    UITableViewDelegate, UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return heroes.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "HeroCell",
            for: indexPath
        )

        let hero = heroes[indexPath.row]

        cell.textLabel?.text = hero.name

        let gender = hero.appearance.gender ?? "-"

        switch gender {

        case "Male":
            cell.imageView?.image =
                UIImage(systemName: "person.fill")
            cell.imageView?.tintColor = .systemBlue

        case "Female":
            cell.imageView?.image =
                UIImage(systemName: "person.fill")
            cell.imageView?.tintColor = .systemPink

        default:
            cell.imageView?.image =
                UIImage(systemName: "questionmark.circle.fill")
            cell.imageView?.tintColor = .secondaryLabel
        }

        return cell
    }

    // Open Detail Screen
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        selectedHero = heroes[indexPath.row]

        performSegue(
            withIdentifier: "showHeroDetail",
            sender: self
        )

        tableView.deselectRow(at: indexPath, animated: true)
    }

    // Cell press animation
    func tableView(
        _ tableView: UITableView,
        didHighlightRowAt indexPath: IndexPath
    ) {
        guard let cell = tableView.cellForRow(at: indexPath) else {
            return
        }

        UIView.animate(withDuration: 0.15) {
            cell.contentView.transform =
                CGAffineTransform(scaleX: 0.96, y: 0.96)
        }
    }

    func tableView(
        _ tableView: UITableView,
        didUnhighlightRowAt indexPath: IndexPath
    ) {
        guard let cell = tableView.cellForRow(at: indexPath) else {
            return
        }

        UIView.animate(withDuration: 0.15) {
            cell.contentView.transform = .identity
        }
    }
}
