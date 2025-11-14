//
//  ImageLoader.swift
//  PhotoGallery
//
//  Created by evgeniyf on 27.10.2025.
//

import UIKit

protocol ImageLoaderType {
    func loadImage(_ url: URL) async throws -> UIImage?
    func clearCache() async
}

actor ImageLoader {
    
    private let storageManager: StorageManagerType = StorageManager()
    private var runningTasks: [URL: Task<UIImage, Error>] = [:]
    
    static let shared = ImageLoader()
    private init() {}
}

extension ImageLoader: ImageLoaderType {
    
    func loadImage(_ url: URL) async throws -> UIImage? {
        if storageManager.isCached(url: url) {
            return await storageManager.getImage(for: url)
        }
        
        if let task = runningTasks[url] {
            return try await task.value
        }
        
        let task = Task {
            defer { runningTasks[url] = nil }
            
            guard let img = try await download(url) else {
                throw URLError(.cannotDecodeRawData)
            }
            let resizedImage = img.resizeTo1024
            storageManager.cacheImage(resizedImage.jpegData(compressionQuality: .greatestFiniteMagnitude) ?? Data(), for: url)
            return resizedImage
        }
        
        runningTasks[url] = task
        return try await task.value
    }
    
    func clearCache() {
        storageManager.clearCache()
        runningTasks.values.forEach { $0.cancel() }
        runningTasks = [:]
    }
}

// MARK: - Private methods

extension ImageLoader {
    
    private func download(_ url: URL) async throws -> UIImage? {
        let (data, _) = try await URLSession.shared.data(from: url)
        return UIImage(data: data)
    }
}
