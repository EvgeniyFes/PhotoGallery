//
//  UIView.swift
//  PhotoGallery
//
//  Created by evgeniyf on 27.10.2025.
//

import UIKit

extension UIView {
    
    func bindToSuperview(top: CGFloat = 0.0,
                         bottom: CGFloat = 0.0,
                         leading: CGFloat = 0.0,
                         trailing: CGFloat = 0.0) {
        guard let superview = superview else { return }
        
        translatesAutoresizingMaskIntoConstraints = false
        topAnchor.constraint(equalTo: superview.topAnchor, constant: top).isActive = true
        bottomAnchor.constraint(equalTo: superview.bottomAnchor, constant: bottom).isActive = true
        leadingAnchor.constraint(equalTo: superview.leadingAnchor, constant: leading).isActive = true
        trailingAnchor.constraint(equalTo: superview.trailingAnchor, constant: trailing).isActive = true
    }
}
