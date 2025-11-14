//
//  PhotoGalleryViewModel.swift
//  PhotoGallery
//
//  Created by evgeniyf on 14.11.2025.
//

import UIKit

private enum Constants {
    
    static let imageURLs: [String] = [
        "https://images.pexels.com/photos/378570/pexels-photo-378570.jpeg",
        "https://images.pexels.com/photos/32046557/pexels-photo-32046557.jpeg",
        "https://images.pexels.com/photos/16118899/pexels-photo-16118899.jpeg",
        "https://images.pexels.com/photos/2408219/pexels-photo-2408219.jpeg",
        "https://images.pexels.com/photos/5534659/pexels-photo-5534659.jpeg",
        "https://images.pexels.com/photos/2445784/pexels-photo-2445784.jpeg"
    ]
}

protocol PhotoGalleryViewModelType {
    var imagesCount: Int { get }
    
    func loadImage(at index: Int) async -> UIImage?
    func removeImage(at index: Int)
    func refresh()
}

final class PhotoGalleryViewModel {
    
    private let imageLoader: ImageLoaderType
    private var imageURLs: [String] = Constants.imageURLs
    
    init(imageLoader: ImageLoaderType) {
        self.imageLoader = imageLoader
    }
}

// MARK: Public methods

extension PhotoGalleryViewModel: PhotoGalleryViewModelType {
    
    var imagesCount: Int {
        imageURLs.count
    }
    
    func loadImage(at index: Int) async -> UIImage? {
        guard let url = URL(string: imageURLs[index]) else { return nil }
        return try? await imageLoader.loadImage(url)
    }
    
    func removeImage(at index: Int) {
        imageURLs.remove(at: index)
    }
    
    func refresh() {
        imageURLs = Constants.imageURLs
        Task { await imageLoader.clearCache() }
    }
}
