//
//  UIViewExtension.swift
//  QuickChat
//
//  Created by Abhay Rana on 28/10/25.
//

import Foundation
import UIKit

extension UIView {
    
    // OUTPUT 1
    func dropShadow(scale: Bool = true) {
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowOffset = .zero //
        layer.shadowRadius = 1.5     // 👈 controls how far the shadow spreads

        // Optional: use bounds to match the shape
        layer.shadowPath = UIBezierPath(rect: bounds).cgPath

        layer.shouldRasterize = true
        layer.rasterizationScale = scale ? UIScreen.main.scale : 1
    }

}
