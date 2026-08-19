//
//  SeriesViewController.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import UIKit

class SeriesViewController: UIViewController,
                            UITableViewDataSource,
                            UITableViewDelegate {

    let viewModel = SeriesViewModel()

    @IBOutlet weak var tableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        tableView.dataSource = self
        tableView.delegate = self

        Task {
            await viewModel.getSeries()

            await MainActor.run {
                self.tableView.reloadData()
            }
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.series.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesCell", for: indexPath) as! SeriesCell

        let series = viewModel.series[indexPath.row]

        Task {
            await cell.configure(with: series)
        }

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let series = viewModel.series[indexPath.row]

        print("SEÇİLEN DİZİ:", series.name)
        print("SEÇİLEN ID:", series.id)

        performSegue(withIdentifier: "seriesDetail", sender: series.id)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {

        if segue.identifier == "seriesDetail" {

            let detailViewController = segue.destination as! SeriesDetailViewController

            detailViewController.seriesID = sender as? Int

            print(
                "SERIES DETAIL'E GÖNDERİLEN ID:",
                sender as Any
            )
        }
    }
}
