//
//  UIImage.swift
//  PhotoGallery
//
//  Created by evgeniyf on 28.10.2025.
//

import UIKit

extension UIImage {
    
    var resizeTo1024: UIImage {
        return resizeImage(targetSize: .init(width: 1024, height: 1024))
    }
    
    func resizeImage(targetSize: CGSize) -> UIImage {
        let size = size
        
        let widthRatio = targetSize.width / size.width
        let heightRatio = targetSize.height / size.height
        let minRatio = min(widthRatio, heightRatio)
        let newSize = CGSize(width: size.width * minRatio, height: size.height * minRatio)
        let rect = CGRect(origin: .zero, size: newSize)
        
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage!
    }
}
