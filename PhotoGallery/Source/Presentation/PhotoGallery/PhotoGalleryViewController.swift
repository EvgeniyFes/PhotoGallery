//
//  PhotoGalleryViewController.swift
//  PhotoGallery
//
//  Created by evgeniyf on 27.10.2025.
//

import UIKit

private enum Constants {
    static let cellBorder: CGFloat = 10
}

final class PhotoGalleryViewController: UIViewController {
    
    // MARK: Private properties
    
    private let viewModel: PhotoGalleryViewModelType
    
    private var collectionView: UICollectionView!
    private var refreshControl = UIRefreshControl()
    private var emptyLabel = EmptyLabel()
    
    // MARK: - Initialization
    
    init(viewModel: PhotoGalleryViewModelType) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Photo Gallery"
        setupUI()
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        collectionView.collectionViewLayout.invalidateLayout()
    }
}

// MARK: - DataSource

extension PhotoGalleryViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        emptyLabel.isHidden = viewModel.imagesCount != 0
        return viewModel.imagesCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PhotoCell.reuseId, for: indexPath) as? PhotoCell else {
            return UICollectionViewCell()
        }
        
        cell.showPlaceholder()
        Task {
            let image = await viewModel.loadImage(at: indexPath.item)
            cell.setImage(image)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.bounds.width - 2 * Constants.cellBorder
        return CGSize(width: width, height: width)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let cell = collectionView.cellForItem(at: indexPath) as? PhotoCell,
              cell.isImageLoadingComplete else {
            return
        }
        
        viewModel.removeImage(at: indexPath.item)
        collectionView.deleteItems(at: [indexPath])
    }
}

// MARK: - Actions

extension PhotoGalleryViewController {

    @objc private func handleRefresh() {
        viewModel.refresh()
        collectionView.reloadData()
        refreshControl.endRefreshing()
    }
}

// MARK: - Private methods

extension PhotoGalleryViewController {
    
    private func setupUI() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = Constants.cellBorder
        layout.sectionInset = UIEdgeInsets(top: Constants.cellBorder,
                                           left: Constants.cellBorder,
                                           bottom: Constants.cellBorder,
                                           right: Constants.cellBorder)
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.register(PhotoCell.self, forCellWithReuseIdentifier: PhotoCell.reuseId)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.alwaysBounceVertical = true
        
        view.addSubview(collectionView)
        view.addSubview(emptyLabel)
        collectionView.bindToSuperview()
        emptyLabel.bindToSuperview()
        
        refreshControl.addTarget(self, action: #selector(handleRefresh), for: .valueChanged)
        collectionView.refreshControl = refreshControl
    }
}
