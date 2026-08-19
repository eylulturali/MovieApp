//
//  MovieDetailViewController.swift
//  MovieApp
//

import UIKit

class MovieDetailViewController: UIViewController {

    var movieID: Int?
    let networkService = NetworkService()

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var contentView: UIView!
  
    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var genreLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var releaseDateLabel: UILabel!
    @IBOutlet weak var summaryLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        setupScrollView()

        guard let movieID = movieID else {
            print("❌ Movie ID bulunamadı")
            return
        }

        print("🎬 DETAIL ID:", movieID)

        Task {
            await loadMovieDetail(id: movieID)
        }
    }

    func setupUI() {
        view.backgroundColor = .systemBackground

        
        posterImageView.contentMode = .scaleAspectFit
        posterImageView.clipsToBounds = true
        posterImageView.layer.cornerRadius = 12

        
        titleLabel.numberOfLines = 0
        titleLabel.lineBreakMode = .byWordWrapping
        titleLabel.font = UIFont.boldSystemFont(ofSize: 22)

        
        ratingLabel.numberOfLines = 0
        genreLabel.numberOfLines = 0
        durationLabel.numberOfLines = 0
        releaseDateLabel.numberOfLines = 0

        
        summaryLabel.numberOfLines = 0
        summaryLabel.lineBreakMode = .byWordWrapping
        summaryLabel.textAlignment = .left
    }

    func setupScrollView() {
        scrollView.isScrollEnabled = true
        scrollView.alwaysBounceVertical = true
        scrollView.alwaysBounceHorizontal = false
        scrollView.showsVerticalScrollIndicator = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.contentInsetAdjustmentBehavior = .automatic
    }

    func loadMovieDetail(id: Int) async {
        print("📡 DETAIL API ÇAĞRILIYOR:", id)

        do {
            let movie = try await networkService.getMovieDetail(id: id)

            await MainActor.run {
                
                self.titleLabel.text = movie.title
                self.ratingLabel.text = "⭐ Rating: \(String(format: "%.1f", movie.voteAverage))"
                self.genreLabel.text = "🎭 Genre: " + movie.genres.map { $0.name }.joined(separator: ", ")

                if let runtime = movie.runtime {
                    let hours = runtime / 60
                    let minutes = runtime % 60
                    if hours > 0 {
                        self.durationLabel.text = "⏱ Duration: \(hours)h \(minutes)min"
                    } else {
                        self.durationLabel.text = "⏱ Duration: \(minutes) min"
                    }
                } else {
                    self.durationLabel.text = "⏱ Duration: N/A"
                }

                self.releaseDateLabel.text = "📅 Release Date: \(movie.releaseDate)"
                self.summaryLabel.text = movie.overview

                
                self.view.setNeedsLayout()
                self.view.layoutIfNeeded()
            }

        
            if let posterPath = movie.posterPath {
                let imageURL = "https://image.tmdb.org/t/p/w500\(posterPath)"

                guard let url = URL(string: imageURL) else { return }

                do {
                    let (data, _) = try await URLSession.shared.data(from: url)
                    guard let image = UIImage(data: data) else { return }

                    await MainActor.run {
                        self.posterImageView.image = image
                        self.view.setNeedsLayout()
                        self.view.layoutIfNeeded()
                    }
                } catch {
                    print("POSTER HATASI:", error)
                }
            }

        } catch {
            print("MOVIE DETAIL HATASI:", error)
        }
    }
}
