//
//  ViewController.swift
//  MultipleCollectionViews
//
//  Two collection views on one screen: a horizontal strip of categories and
//  a grid of the items in the selected category. Each collection view gets
//  its own Rx binding, so neither needs a data source that switches on
//  "which collection view is asking".
//

import UIKit
import RxSwift
import RxCocoa
import RxRelay

struct Category: Equatable {
    let name: String
    let color: UIColor
    let items: [String]
}

let categories = [
    Category(name: "Fruit", color: .systemRed,
             items: ["Apple", "Banana", "Cherry", "Grape", "Lemon", "Mango", "Orange", "Peach", "Pear"]),
    Category(name: "Vegetables", color: .systemGreen,
             items: ["Bean", "Broccoli", "Cabbage", "Carrot", "Corn", "Onion", "Pea", "Potato"]),
    Category(name: "Bakery", color: .systemOrange,
             items: ["Bagel", "Baguette", "Croissant", "Muffin", "Pretzel", "Rye", "Scone"]),
    Category(name: "Drinks", color: .systemBlue,
             items: ["Coffee", "Juice", "Lemonade", "Milk", "Soda", "Tea", "Water"]),
    Category(name: "Dairy", color: .systemYellow,
             items: ["Butter", "Cheese", "Cream", "Yogurt"]),
]

final class LabelCell: UICollectionViewCell {
    let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 10
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.adjustsFontSizeToFitWidth = true
        label.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()
    private let selectedCategory = BehaviorRelay(value: categories[0])

    private let categoryLayout: UICollectionViewFlowLayout = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 110, height: 44)
        layout.minimumLineSpacing = 8
        layout.sectionInset = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
        return layout
    }()

    private let itemLayout: UICollectionViewFlowLayout = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        return layout
    }()

    private lazy var categoryView = UICollectionView(frame: .zero, collectionViewLayout: categoryLayout)
    private lazy var itemView = UICollectionView(frame: .zero, collectionViewLayout: itemLayout)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        for collectionView in [categoryView, itemView] {
            collectionView.backgroundColor = .clear
            collectionView.register(LabelCell.self, forCellWithReuseIdentifier: "Cell")
            collectionView.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(collectionView)
        }
        categoryView.showsHorizontalScrollIndicator = false

        NSLayoutConstraint.activate([
            categoryView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            categoryView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            categoryView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            categoryView.heightAnchor.constraint(equalToConstant: 60),

            itemView.topAnchor.constraint(equalTo: categoryView.bottomAnchor),
            itemView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            itemView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            itemView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

        // Top: the categories. Re-rendered when the selection changes so the
        // selected one is filled.
        selectedCategory
            .map { selected in categories.map { ($0, $0 == selected) } }
            .bind(to: categoryView.rx.items(cellIdentifier: "Cell", cellType: LabelCell.self)) { _, element, cell in
                let (category, isSelected) = element
                cell.label.text = category.name
                cell.label.textColor = isSelected ? .white : category.color
                cell.contentView.backgroundColor = isSelected
                    ? category.color : category.color.withAlphaComponent(0.15)
            }
            .disposed(by: disposeBag)

        categoryView.rx.itemSelected
            .map { categories[$0.item] }
            .bind(to: selectedCategory)
            .disposed(by: disposeBag)

        // Bottom: the items of the selected category.
        selectedCategory
            .map { category in category.items.map { ($0, category.color) } }
            .bind(to: itemView.rx.items(cellIdentifier: "Cell", cellType: LabelCell.self)) { _, element, cell in
                let (item, color) = element
                cell.label.text = item
                cell.label.textColor = .label
                cell.contentView.backgroundColor = color.withAlphaComponent(0.25)
            }
            .disposed(by: disposeBag)

        selectedCategory
            .map { $0.name }
            .bind(to: rx.title)
            .disposed(by: disposeBag)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // Three columns.
        let inset = itemLayout.sectionInset.left + itemLayout.sectionInset.right
        let width = floor((itemView.bounds.width - inset - 2 * itemLayout.minimumInteritemSpacing) / 3)
        if width > 0 && itemLayout.itemSize.width != width {
            itemLayout.itemSize = CGSize(width: width, height: width)
        }
    }
}
