//
//  ViewController.swift
//  EmbeddedCollectionView
//
//  A table whose rows each hold a horizontally scrolling collection view,
//  like an app store's shelves. The table is bound with `rx.items`; each row
//  binds its own collection view, and resets that binding in
//  `prepareForReuse` by replacing its DisposeBag.
//

import UIKit
import RxSwift
import RxCocoa

struct Shelf {
    let title: String
    let color: UIColor
    let apps: [String]
}

let shelves = [
    Shelf(title: "Games", color: .systemPurple,
          apps: ["Puzzle Quest", "Space Race", "Word Hunt", "Tiny Farm", "Card Clash", "Sky Jump"]),
    Shelf(title: "Productivity", color: .systemBlue,
          apps: ["Notes Pro", "Todo Today", "Calendar+", "Focus", "Scanner", "Mail Box"]),
    Shelf(title: "Photo & Video", color: .systemPink,
          apps: ["Filters", "Clip Cut", "Collage", "Retouch", "Slow Mo"]),
    Shelf(title: "Health", color: .systemGreen,
          apps: ["Step Count", "Sleep Well", "Water Log", "Yoga Daily", "Run Coach", "Calm"]),
    Shelf(title: "Travel", color: .systemOrange,
          apps: ["Maps Go", "Trip Plan", "Phrasebook", "Currency", "Flight Track"]),
]

final class AppCell: UICollectionViewCell {
    let icon = UIView()
    let nameLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        icon.layer.cornerRadius = 18
        nameLabel.font = .systemFont(ofSize: 13)
        nameLabel.textAlignment = .center
        for subview in [icon, nameLabel] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            icon.topAnchor.constraint(equalTo: contentView.topAnchor),
            icon.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            icon.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            icon.heightAnchor.constraint(equalTo: icon.widthAnchor),
            nameLabel.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 6),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

final class ShelfCell: UITableViewCell {
    static let identifier = "ShelfCell"

    let titleLabel = UILabel()
    let collectionView: UICollectionView
    private(set) var disposeBag = DisposeBag()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 84, height: 110)
        layout.minimumLineSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none

        titleLabel.font = .systemFont(ofSize: 22, weight: .bold)
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.register(AppCell.self, forCellWithReuseIdentifier: "App")

        for subview in [titleLabel, collectionView] as [UIView] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            collectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            collectionView.heightAnchor.constraint(equalToConstant: 112),
            collectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        // Drops the previous shelf's binding before the next one is made.
        disposeBag = DisposeBag()
    }

    func configure(with shelf: Shelf, onSelect: @escaping (String) -> Void) {
        titleLabel.text = shelf.title
        // `rx.items` requires the data source to be unset.
        collectionView.dataSource = nil
        Observable.just(shelf.apps)
            .bind(to: collectionView.rx.items(cellIdentifier: "App", cellType: AppCell.self)) { index, app, cell in
                cell.nameLabel.text = app
                let alpha = 1 - CGFloat(index) * 0.1
                cell.icon.backgroundColor = shelf.color.withAlphaComponent(alpha)
            }
            .disposed(by: disposeBag)
        collectionView.contentOffset = .zero

        collectionView.rx.modelSelected(String.self)
            .subscribe(onNext: onSelect)
            .disposed(by: disposeBag)
    }
}

class ViewController: UITableViewController {

    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = nil
        tableView.separatorStyle = .none
        tableView.register(ShelfCell.self, forCellReuseIdentifier: ShelfCell.identifier)

        Observable.just(shelves)
            .bind(to: tableView.rx.items(cellIdentifier: ShelfCell.identifier,
                                         cellType: ShelfCell.self)) { [weak self] _, shelf, cell in
                cell.configure(with: shelf) { app in
                    self?.title = app
                }
            }
            .disposed(by: disposeBag)
    }
}
