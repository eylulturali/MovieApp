//
//  SeriesDetailViewController.swift
//  MovieApp
//
//  Created by Eylül Turalı on 16.08.2026.
//

import UIKit

class SeriesDetailViewController: UIViewController {
    
    var seriesID: Int?
    
    let networkService = NetworkService()
    
    
    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var releaseDateLabel: UILabel!
    @IBOutlet weak var summaryLabel: UILabel!
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var contentView: UIView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupScrollView()
        setupLabels()
        
        guard let seriesID = seriesID else {
            print("Series ID bulunamadı")
            return
        }
        
        print("SERIES DETAIL ID:", seriesID)
        
        Task {
            await loadSeriesDetail(id: seriesID)
        }
    }
    
    
    func setupUI() {
        
        view.backgroundColor = .systemBackground
        
        
        posterImageView.contentMode = .scaleAspectFit
        posterImageView.clipsToBounds = true
        posterImageView.layer.cornerRadius = 12
        
        
        titleLabel.numberOfLines = 0
        titleLabel.lineBreakMode = .byWordWrapping
        
        
        summaryLabel.numberOfLines = 0
        summaryLabel.lineBreakMode = .byWordWrapping
        summaryLabel.textAlignment = .left
        
        
        ratingLabel.numberOfLines = 0
        durationLabel.numberOfLines = 0
        releaseDateLabel.numberOfLines = 0
    }
    
    func setupScrollView() {
        
        scrollView.isScrollEnabled = true
        scrollView.alwaysBounceVertical = true
        scrollView.alwaysBounceHorizontal = false
        
        scrollView.showsVerticalScrollIndicator = true
        scrollView.showsHorizontalScrollIndicator = false
        
        
        scrollView.contentInsetAdjustmentBehavior = .automatic
    }
    
    
    func setupLabels() {
        
        summaryLabel.numberOfLines = 0
        summaryLabel.lineBreakMode = .byWordWrapping
        
        titleLabel.numberOfLines = 0
        ratingLabel.numberOfLines = 0
        durationLabel.numberOfLines = 0
        releaseDateLabel.numberOfLines = 0
    }
    
    func loadSeriesDetail(id: Int) async {
        
        print("SERIES DETAIL API ÇAĞRILIYOR:", id)
        
        do {
            
            let series = try await networkService.getSeriesDetail(id: id)
            
            print("SERIES DETAIL GELDİ")
            print("TITLE:", series.name)
            print("RATING:", series.voteAverage)
            print("DATE:", series.firstAirDate)
            print("OVERVIEW:", series.overview)
            
            
            await MainActor.run {
                
                self.titleLabel.text = series.name
                
                self.ratingLabel.text =
                "⭐ \(String(format: "%.1f", series.voteAverage))"
                
                
                if let runtime = series.episodeRunTime.first {
                    
                    let hours = runtime / 60
                    let minutes = runtime % 60
                    
                    if hours > 0 {
                        
                        self.durationLabel.text =
                        "⏱ \(hours)h \(minutes)min"
                        
                    } else {
                        
                        self.durationLabel.text =
                        "⏱ \(minutes) min"
                    }
                    
                } else {
                    
                    self.durationLabel.text = "⏱ N/A"
                }
                
                
                self.releaseDateLabel.text = "📅 \(series.firstAirDate)"
                
                
                self.summaryLabel.text = series.overview
                
                self.view.setNeedsLayout()
                self.view.layoutIfNeeded()
            }
            
            
            
            if let posterPath = series.posterPath {
                
                let imageURL = "https://image.tmdb.org/t/p/w500\(posterPath)"
                
                guard let url = URL(string: imageURL) else {
                    
                    print("POSTER URL HATALI")
                    return
                }
                
                do {
                    
                    let (data, _) = try await URLSession.shared.data(from: url)
                    
                    guard let image = UIImage(data: data) else {
                        
                        print(" IMAGE OLUŞTURULAMADI")
                        return
                    }
                    
                    await MainActor.run {
                        
                        self.posterImageView.image = image
                        
                        
                        self.posterImageView.contentMode = .scaleAspectFit
                        self.posterImageView.clipsToBounds = true
                        
                        self.view.setNeedsLayout()
                        self.view.layoutIfNeeded()
                    }
                    
                    print("SERIES POSTER YÜKLENDİ")
                    
                } catch {
                    
                    print("POSTER HATASI:", error)
                }
            }
            
        } catch {
            
            print("SERIES DETAIL HATASI:", error)
        }
    }
}
