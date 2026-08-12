//
//  SeriesCell.swift
//  MovieApp
//
//  Created by Eylül Turalı on 11.08.2026.
//

import UIKit

class SeriesCell: UITableViewCell {
    
    @IBOutlet weak var posterImagView: UIImageView!
    
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}
