//
//  ViewController.swift
//  CustomCollectionView
//
//  A two-column grid of custom cells. The items are bound to the collection
//  view with `rx.items(cellIdentifier:cellType:)` and taps are read with
//  `rx.modelSelected`.
//

import UIKit
import RxSwift
import RxCocoa

struct Destination {
    let name: String
    let symbol: String
    let color: UIColor
}

let destinations = [
    Destination(name: "Beach", symbol: "sun.max.fill", color: .systemOrange),
    Destination(name: "Mountains", symbol: "triangle.fill", color: .systemGreen),
    Destination(name: "City", symbol: "building.2.fill", color: .systemIndigo),
    Destination(name: "Lake", symbol: "drop.fill", color: .systemBlue),
    Destination(name: "Desert", symbol: "flame.fill", color: .systemRed),
    Destination(name: "Forest", symbol: "leaf.fill", color: .systemTeal),
    Destination(name: "Snow", symbol: "snow", color: .systemGray),
    Destination(name: "Island", symbol: "cloud.sun.fill", color: .systemPink),
    Destination(name: "Night Sky", symbol: "moon.stars.fill", color: .systemPurple),
    Destination(name: "Countryside", symbol: "house.fill", color: .systemYellow),
]

final class DestinationCell: UICollectionViewCell {
    static let identifier = "DestinationCell"

    let imageView = UIImageView()
    let nameLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true

        imageView.tintColor = .white
        imageView.contentMode = .scaleAspectFit
        nameLabel.textColor = .white
        nameLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        nameLabel.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [imageView, nameLabel])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)
        NSLayoutConstraint.activate([
            imageView.heightAnchor.constraint(equalToConstant: 44),
            stack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with destination: Destination) {
        contentView.backgroundColor = destination.color
        imageView.image = UIImage(systemName: destination.symbol)
        nameLabel.text = destination.name
    }
}

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()
    private let layout = UICollectionViewFlowLayout()
    private lazy var collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        layout.minimumInteritemSpacing = 12
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)

        collectionView.backgroundColor = .systemBackground
        collectionView.register(DestinationCell.self, forCellWithReuseIdentifier: DestinationCell.identifier)
        collectionView.frame = view.bounds
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(collectionView)

        Observable.just(destinations)
            .bind(to: collectionView.rx.items(cellIdentifier: DestinationCell.identifier,
                                              cellType: DestinationCell.self)) { _, destination, cell in
                cell.configure(with: destination)
            }
            .disposed(by: disposeBag)

        collectionView.rx.modelSelected(Destination.self)
            .map { $0.name }
            .bind(to: rx.title)
            .disposed(by: disposeBag)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // Two columns, with square cells, whatever the screen width.
        let inset = layout.sectionInset.left + layout.sectionInset.right
        let width = floor((collectionView.bounds.width - inset - layout.minimumInteritemSpacing) / 2)
        if width > 0 && layout.itemSize.width != width {
            layout.itemSize = CGSize(width: width, height: width * 0.75)
        }
    }
}
