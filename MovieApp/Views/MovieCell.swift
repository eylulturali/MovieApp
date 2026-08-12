import UIKit

class MovieCell: UICollectionViewCell {

    @IBOutlet weak var posterImageView: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()

        posterImageView.backgroundColor = .gray
        posterImageView.contentMode = .scaleAspectFill
        posterImageView.clipsToBounds = true

        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true
    }

    func configure(with movie: Movie) {

        posterImageView.image = nil

        let imageURL = "https://image.tmdb.org/t/p/w500\(movie.posterPath)"

        guard let url = URL(string: imageURL) else {
            return
        }

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)

                guard let image = UIImage(data: data) else {
                    return
                }

                await MainActor.run {
                    self.posterImageView.image = image
                }

            } catch {
                print("Image loading error:", error)
            }
        }
    }
}
