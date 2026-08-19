//
//  SeriesCell.swift
//  MovieApp
//

import UIKit

class SeriesCell: UITableViewCell {
    
    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    
    private var imageTask: Task<Void, Never>?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        posterImageView.backgroundColor = .systemGray6
        posterImageView.contentMode = .scaleAspectFill
        posterImageView.clipsToBounds = true
        posterImageView.layer.cornerRadius = 8
        
        ratingLabel.font = .systemFont(ofSize: 12, weight: .bold)
            ratingLabel.backgroundColor = .systemBlue
            ratingLabel.textColor = .white
            ratingLabel.textAlignment = .center
            ratingLabel.layer.cornerRadius = 12
            ratingLabel.clipsToBounds = true
    }
    
    func configure(with series: Series) {
        imageTask?.cancel()
        posterImageView.image = nil
        
        titleLabel.text = series.name
        
    
        let starAttachment = NSTextAttachment()
        let starConfig = UIImage.SymbolConfiguration(pointSize: 11, weight: .bold)
        starAttachment.image = UIImage(systemName: "star.fill", withConfiguration: starConfig)?.withTintColor(.white, renderingMode: .alwaysOriginal)
        
        let attributedString = NSMutableAttributedString(attachment: starAttachment)
        attributedString.append(NSAttributedString(string: " \(String(format: "%.1f", series.voteAverage))"))
        
        ratingLabel.attributedText = attributedString
        
    
        guard let posterPath = series.posterPath else {
            print("Poster path yok:", series.name)
            return
        }
        
        let imageURL = "https://image.tmdb.org/t/p/w500\(posterPath)"
        guard let url = URL(string: imageURL) else {
            print("URL oluşturulamadı")
            return
        }
        
        imageTask = Task { [weak self] in
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                
                guard !Task.isCancelled, let image = UIImage(data: data) else { return }
                
                await MainActor.run {
                    guard let self = self, !Task.isCancelled else { return }
                    self.posterImageView.image = image
                }
            } catch {
                if !Task.isCancelled {
                    print("Poster yüklenemedi:", error)
                }
            }
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        imageTask = nil
        posterImageView.image = nil
        titleLabel.text = nil
        ratingLabel.attributedText = nil
        ratingLabel.text = nil
    }
}
