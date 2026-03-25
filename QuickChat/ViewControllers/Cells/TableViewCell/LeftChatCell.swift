//
//  LeftChatCell.swift
//  TwinTravel
//
//  Created by Dharmani Apps on 24/06/25.
//

import UIKit

class LeftChatCell: UITableViewCell {
    
    //MARK: - IBOutlet
    @IBOutlet weak var reactionCount: UILabel!
    @IBOutlet weak var reactionEmoji: UILabel!
    @IBOutlet weak var lblTotalReactionCount: UILabel!
    @IBOutlet weak var viewReactionCount: UIView!
    @IBOutlet weak var btnOpenBottomSheet: UIButton!
    @IBOutlet var reactionStackCollection: [UIStackView]!
    @IBOutlet weak var viewReaction: UIView!
    @IBOutlet weak var imgUser: UIImageView!
    @IBOutlet weak var lblReactionCount: UILabel!
    @IBOutlet weak var btnOpenReaction: UIButton!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblMessage: UILabel!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var mainContentView: UIView!
    
    //MARK: - Variables
    var onReactionTap: (() -> Void)?
    
    //MARK: - cell lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        DispatchQueue.main.async {
            self.setupFont()
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        DispatchQueue.main.async {
            self.mainContentView.roundedCorners([.topLeft, .topRight, .bottomRight], radius: 24)
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    //MARK: - cell methods
//    func configureCell(model: ChatMessage) {
//        if let reactions = model.otherReactions, reactions.count != 0 {
//            self.viewReaction.isHidden = false
//            self.reactionEmoji.isHidden = false
//            if let codePoint = Int(reactions.first?.reactionUnicode ?? "", radix: 16),
//               let unicodeScalar = UnicodeScalar(codePoint) {
//                let emojiString = String(unicodeScalar)
//                self.reactionEmoji.text = emojiString
//            }
//            else {
//                if let emoji = decodeEmoji(from: reactions.first?.reactionUnicode ?? "") {
//                    self.reactionEmoji.text = emoji
//                }
//            }
//            self.reactionCount.isHidden = false
//            self.reactionCount.text = "\(reactions.first?.count ?? 0)"
//            
//            let totalCount = reactions.count
//            if totalCount > 1 {
//                self.viewReactionCount.isHidden = false
//                self.lblTotalReactionCount.isHidden = false
//                self.lblTotalReactionCount.text = "+ \(totalCount - 1)"
//            } else {
//                self.viewReactionCount.isHidden = true
//                self.lblTotalReactionCount.isHidden = true
//            }
//        }
//        else {
//            self.viewReactionCount.isHidden = true
//            self.lblTotalReactionCount.isHidden = true
//            self.viewReaction.isHidden = true
//            self.reactionEmoji.isHidden = true
//            self.reactionCount.isHidden = true
//        }
//    }
    
    func setupFont() {
//        self.reactionEmoji.font = UIFont(name: FONT_NAME.nunitoMedium.rawValue, size: 14)
//        self.lblUserName.font = UIFont(name: FONT_NAME.nunitoMedium.rawValue, size: 14)
    }
    
    //MARK: - IBActions
    @IBAction func openSheetAction(_ sender: UIButton) {
    }
    
    @IBAction func openSheetActionn(_ sender: UIButton) {
        onReactionTap?()
    }
}
