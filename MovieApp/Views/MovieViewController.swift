//
//  MovieViewController.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import UIKit

class MovieViewController: UIViewController,
                           UICollectionViewDataSource,
                           UICollectionViewDelegate,
                           UICollectionViewDelegateFlowLayout {

    let viewModel = MovieViewModel()

    @IBOutlet weak var collectionView: UICollectionView!

    override func viewDidLoad() {
        super.viewDidLoad()

        collectionView.dataSource = self
        collectionView.delegate = self

        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {

            layout.scrollDirection = .vertical
            layout.estimatedItemSize = .zero

            layout.minimumLineSpacing = 12
            layout.minimumInteritemSpacing = 12

            layout.sectionInset = UIEdgeInsets(
                top: 12,
                left: 12,
                bottom: 12,
                right: 12
            )
        }

        getMovies()
    }

    private func getMovies() {

        Task {
            await viewModel.getMovies()

            await MainActor.run {
                self.collectionView.reloadData()
            }
        }
    }

    func collectionView(_ collectionView: UICollectionView,numberOfItemsInSection section: Int) -> Int {
        return viewModel.movies.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MovieCell", for: indexPath) as! MovieCell

        let movie = viewModel.movies[indexPath.item]

        cell.configure(with: movie)

        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {

        let spacing: CGFloat = 12
        let sideInsets: CGFloat = 24

        let availableWidth = collectionView.bounds.width - sideInsets - spacing

        let cellWidth = availableWidth / 2
        let cellHeight = (cellWidth * 1.5) + 36

        return CGSize(
            width: cellWidth,
            height: cellHeight
        )
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
       return 12
    }

    func collectionView( _ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 12
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(
            top: 12,
            left: 12,
            bottom: 12,
            right: 12
        )
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

        let movie = viewModel.movies[indexPath.item]

        print("SEÇİLEN FİLM:", movie.title)
        print("SEÇİLEN ID:", movie.id)

        performSegue(
            withIdentifier: "movieDetail",
            sender: movie.id
        )
    }

    override func prepare(
        for segue: UIStoryboardSegue,
        sender: Any?
    ) {

        if segue.identifier == "movieDetail" {

            let detailViewController = segue.destination as! MovieDetailViewController

            detailViewController.movieID = sender as? Int

            print(
                "DETAIL'E GÖNDERİLEN ID:",
                sender as Any
            )
        }
    }
}
