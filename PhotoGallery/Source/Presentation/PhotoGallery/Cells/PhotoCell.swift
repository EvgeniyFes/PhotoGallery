//
//  PhotoCell.swift
//  PhotoGallery
//
//  Created by evgeniyf on 27.10.2025.
//

import UIKit

private enum Constants {
    static let reuseId = "PhotoCell"
    static let cellColor = UIColor.lightGray
    static let cornerRadius: CGFloat = 8
}

protocol PhotoCellType {
    var isImageLoadingComplete: Bool { get }
    
    func showPlaceholder()
    func setImage(_ image: UIImage?)
}

final class PhotoCell: UICollectionViewCell, PhotoCellType {
    static let reuseId = Constants.reuseId
    
    // MARK: - Properties
    
    private let spinner = UIActivityIndicatorView(style: .large)
    private let imageView = UIImageView()
    private var isLoaded = false
    
    // MARK: - Lifecycle
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.image = nil
        isLoaded = false
        spinner.stopAnimating()
    }
}

extension PhotoCell {
    
    private func setupUI() {
        contentView.backgroundColor = Constants.cellColor
        contentView.layer.cornerRadius = Constants.cornerRadius
        contentView.clipsToBounds = true

        imageView.contentMode = .scaleAspectFill
        contentView.addSubview(imageView)
        contentView.addSubview(spinner)

        imageView.bindToSuperview()
        spinner.bindToSuperview()
    }

    func showPlaceholder() {
        imageView.image = nil
        isLoaded = false
        spinner.startAnimating()
    }

    func setImage(_ image: UIImage?) {
        spinner.stopAnimating()
        isLoaded = true
        imageView.image = image ?? UIImage(named: "empty")
    }
    
    var isImageLoadingComplete: Bool {
        isLoaded
    }
}
