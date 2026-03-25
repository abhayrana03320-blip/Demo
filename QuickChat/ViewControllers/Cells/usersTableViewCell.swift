//
//  usersTableViewCell.swift
//  QuickChat
//
//  Created by Abhay Rana on 29/10/25.
//

import UIKit

class usersTableViewCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblName: UILabel!
    
    @IBOutlet weak var lblTime: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
}
