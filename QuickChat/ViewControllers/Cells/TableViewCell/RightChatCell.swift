//
//  RightChatCell.swift
//  TwinTravel
//
//  Created by Dharmani Apps on 24/06/25.
//

import UIKit

class RightChatCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet var reactionStackCollection: [UIStackView]!
    @IBOutlet weak var lblTotalReactionCount: UILabel!
    @IBOutlet weak var btnOpenBottomSheet: UIButton!
    @IBOutlet weak var viewReactionCount: UIView!
    @IBOutlet weak var reactionEmoji: UILabel!
    @IBOutlet weak var reactionCount: UILabel!
    @IBOutlet weak var viewReaction: UIView!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var btnOpenReactions: UIButton!
    @IBOutlet weak var lblMessage: UILabel!
    @IBOutlet weak var mainContentView: UIView!
    
    //MARK: - Variables
    var onReactionTap: (() -> Void)?
    
    //MARK: - cell methods
    override func awakeFromNib() {
        super.awakeFromNib()
        DispatchQueue.main.async {
//            self.reactionEmoji.font = UIFont(name: FONT_NAME.nunitoMedium.rawValue, size: 14)
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        DispatchQueue.main.async {
            self.mainContentView.roundedCorners([.topLeft, .topRight, .bottomLeft], radius: 24)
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
//            if let codePoint = Int(reactions.last?.reactionUnicode ?? "", radix: 16),
//               let unicodeScalar = UnicodeScalar(codePoint) {
//                let emojiString = String(unicodeScalar)
//                self.reactionEmoji.text = emojiString
//            }
//            else {
//                if let emoji = decodeEmoji(from: reactions.last?.reactionUnicode ?? "") {
//                    self.reactionEmoji.text = emoji
//                }
//            }
//            self.reactionCount.isHidden = false
//            self.reactionCount.text = "\(reactions.first?.count ?? 0)"
//            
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
    
    //MARK: - IBActions
    @IBAction func openSheetActionn(_ sender: UIButton) {
    }
    
    @IBAction func openSheetAction(_ sender: UIButton) {
        onReactionTap?()
    }
}

func decodeEmoji(from hexString: String) -> String? {
    var result = ""
    var hex = hexString
    
    while hex.count >= 4 {
        let prefix = String(hex.prefix(4))
        hex = String(hex.dropFirst(4))
        
        if let codePoint = UInt32(prefix, radix: 16),
           let scalar = UnicodeScalar(codePoint) {
            result.append(Character(scalar))
        }
    }
    
    return result.isEmpty ? nil : result
}

extension UIView {
    func roundedCorners(_ corners: UIRectCorner, radius: CGFloat) {
            let path = UIBezierPath(
                roundedRect: self.bounds,
                byRoundingCorners: corners,
                cornerRadii: CGSize(width: radius, height: radius)
            )
            let mask = CAShapeLayer()
            mask.path = path.cgPath
            self.layer.mask = mask
        }
}
