//
//  ChatHeaderCell.swift
//  TwinTravel
//
//  Created by Dharmani Apps on 24/06/25.
//

import UIKit

class ChatHeaderCell: UITableViewCell {

    //MARK: - IBOutlet
    @IBOutlet weak var lblTitle: UILabel!
    
    //MARK: - cell lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
