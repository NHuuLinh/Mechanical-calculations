//
//  SubMainCollectionViewCell.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 2/9/25.
//

import UIKit

class SubMainCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var cellTitle: UILabel!
    @IBOutlet weak var cellIconImage: UIImageView!
    @IBOutlet weak var cellLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }
    func bindleData(data: SubItem){
        cellTitle.text = data.title
        cellIconImage.image = data.iconImage
        cellLabel.text = data.label
        print("data:\(data)")
    }

}
