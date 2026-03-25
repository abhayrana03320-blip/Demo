//
//  LeftChatImageCell.swift
//  TwinTravel
//
//  Created by Dharmani Apps on 04/07/25.
//

import UIKit

class LeftChatImageCell: UITableViewCell {

    //MARK: - IBOutlet
    @IBOutlet var reactionStackCollection: [UIStackView]!
    @IBOutlet weak var btnPreviewImage: UIButton!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var btnOpenBottomSheet: UIButton!
    @IBOutlet weak var userNameHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblTotalReactionCount: UILabel!
    @IBOutlet weak var viewReactionCount: UIView!
    @IBOutlet weak var reactionCount: UILabel!
    @IBOutlet weak var reactionEmoji: UILabel!
    @IBOutlet weak var viewReaction: UIView!
    @IBOutlet weak var btnOpenReaction: UIButton!
    @IBOutlet weak var lblReactionCount: UILabel!
    @IBOutlet weak var imgUserImage: UIImageView!
    @IBOutlet weak var lblMsgTime: UILabel!
    @IBOutlet weak var mainContentView: UIView!
    @IBOutlet weak var imgPhoto: UIImageView!
    
    //MARK: - Variables
    var onReactionTap: (() -> Void)?
    var onImageTap: (() -> Void)?
    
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
//            self.mainContentView.roundedCorners([.topLeft, .topRight, .bottomRight], radius: 24)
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
//        
//    }
    
    func setupFont() {
    }
    
    @IBAction func openSheetActionn(_ sender: UIButton) {
    }
    
    @IBAction func openSheetAction(_ sender: UIButton) {
        onReactionTap?()
    }
    
    @IBAction func previewImageBtnAction(_ sender: UIButton) {
        onImageTap?()
    }
}
