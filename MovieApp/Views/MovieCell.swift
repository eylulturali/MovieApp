import UIKit

class MovieCell: UICollectionViewCell {
    
    @IBOutlet weak var posterImageView: UIImageView!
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
        ratingLabel.layer.cornerRadius = 11
        ratingLabel.clipsToBounds = true
        
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true
        contentView.backgroundColor = .systemBackground
    }
    
    func configure(with movie: Movie) {
        imageTask?.cancel()
        posterImageView.image = nil
       
        let starAttachment = NSTextAttachment()
        let starConfig = UIImage.SymbolConfiguration(pointSize: 10, weight: .bold)
        starAttachment.image = UIImage(systemName: "star.fill", withConfiguration: starConfig)?.withTintColor(.white, renderingMode: .alwaysOriginal)
        
        let attributedString = NSMutableAttributedString(attachment: starAttachment)
        attributedString.append(NSAttributedString(string: " \(String(format: "%.1f", movie.voteAverage))"))
        
        ratingLabel.attributedText = attributedString
        
      
        let imageURL = "https://image.tmdb.org/t/p/w500\(movie.posterPath)"
        guard let url = URL(string: imageURL) else { return }
        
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
                    print("Image loading error:", error)
                }
            }
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        imageTask = nil
        posterImageView.image = nil
        ratingLabel.attributedText = nil
        ratingLabel.text = nil
    }
}
