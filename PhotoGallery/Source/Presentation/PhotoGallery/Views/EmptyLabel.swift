//
//  EmptyLabel.swift
//  PhotoGallery
//
//  Created by evgeniyf on 14.11.2025.
//

import UIKit

final class EmptyLabel: UILabel {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        textAlignment = .center
        font = .systemFont(ofSize: 17, weight: .medium)
        textColor = .lightGray
        text = "No images found"
        adjustsFontForContentSizeCategory = true
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
