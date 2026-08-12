//
//  SeriesViewController.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import UIKit

class SeriesViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    let viewModel = SeriesViewModel()

    @IBOutlet weak var tableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self

        Task {
            await viewModel.getSeries()
            tableView.reloadData()
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.series.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "SeriesCell",
            for: indexPath
        ) as! SeriesCell

        let series = viewModel.series[indexPath.row]

        cell.titleLabel.text = series.name

        return cell
    }
}
