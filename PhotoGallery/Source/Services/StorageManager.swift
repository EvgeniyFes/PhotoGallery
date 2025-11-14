//
//  StorageManager.swift
//  PhotoGallery
//
//  Created by evgeniyf on 27.10.2025.
//

import UIKit

protocol StorageManagerType {
    func isCached(url: URL) -> Bool
    func getImage(for url: URL) async -> UIImage?
    func cacheImage(_ data: Data, for url: URL)
    func clearCache()
}

final class StorageManager: StorageManagerType {
    
    private let fileManager = FileManager.default
    private let cacheDirectory: URL
    
    init() {
        let bundleID = Bundle.main.bundleIdentifier ?? "PhotoGallery"
        cacheDirectory = fileManager.urls(for: .cachesDirectory, in: .userDomainMask).first!
            .appendingPathComponent(bundleID)
            .appendingPathComponent("GalleryCache", isDirectory: true)
        
        if !fileManager.fileExists(atPath: cacheDirectory.path) {
            try? fileManager.createDirectory(at: cacheDirectory, withIntermediateDirectories: true, attributes: nil)
        }
    }
}

// MARK: - StorageManagerType

extension StorageManager {
    
    func isCached(url: URL) -> Bool {
        return fileManager.fileExists(atPath: cacheFileURL(for: url).path)
    }
    
    func getImage(for url: URL) async -> UIImage? {
        guard isCached(url: url) else {
            return nil
        }
        
        let imageURL = cacheFileURL(for: url)
        if let data = try? Data(contentsOf: imageURL),
           let image = UIImage(data: data) {
            return image
        }
        
        return nil
    }
    
    func cacheImage(_ data: Data, for url: URL) {
        do {
            try data.write(to: cacheFileURL(for: url), options: .atomic)
        } catch {
            debugPrint("clearCache error: \(error)")
        }
    }
    
    func clearCache() {
        Task.detached {
            do {
                try self.fileManager.removeItem(at: self.cacheDirectory)
                try self.fileManager.createDirectory(at: self.cacheDirectory, withIntermediateDirectories: true, attributes: nil)
            } catch {
                debugPrint("clearCache error: \(error)")
            }
        }
    }
}

extension StorageManager {
    
    private func cacheFileURL(for url: URL) -> URL {
        return cacheDirectory.appendingPathComponent("\(url.absoluteString.hashValue)")
    }
}
