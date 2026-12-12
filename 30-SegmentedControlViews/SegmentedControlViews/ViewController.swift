//
//  ViewController.swift
//  SegmentedControlViews
//
//  A segmented control in the navigation bar switches between three child
//  view controllers. `rx.selectedSegmentIndex` drives which child is shown.
//

import UIKit
import RxSwift
import RxCocoa

/// A simple list used for each tab.
final class ListViewController: UITableViewController {
    private let items: [String]
    private let disposeBag = DisposeBag()

    init(items: [String]) {
        self.items = items
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = nil
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        Observable.just(items)
            .bind(to: tableView.rx.items(cellIdentifier: "Cell")) { _, item, cell in
                cell.textLabel?.text = item
            }
            .disposed(by: disposeBag)
    }
}

/// A big symbol and a caption, for the middle tab.
final class SymbolViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        let imageView = UIImageView(image: UIImage(systemName: "star.circle.fill"))
        imageView.tintColor = .systemYellow
        imageView.contentMode = .scaleAspectFit
        let label = UILabel()
        label.text = "You have 3 favorites"
        label.textColor = .secondaryLabel
        let stack = UIStackView(arrangedSubviews: [imageView, label])
        stack.axis = .vertical
        stack.spacing = 12
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            imageView.widthAnchor.constraint(equalToConstant: 96),
            imageView.heightAnchor.constraint(equalToConstant: 96),
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }
}

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()
    private let segmentedControl = UISegmentedControl(items: ["Recent", "Favorites", "All"])

    private lazy var tabs: [UIViewController] = [
        ListViewController(items: ["Called Anna", "Messaged Ben", "Called Carla", "Missed call from Dan"]),
        SymbolViewController(),
        ListViewController(items: ["Anna", "Ben", "Carla", "Dan", "Eve", "Frank", "Grace", "Hugo"]),
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        segmentedControl.selectedSegmentIndex = 0
        navigationItem.titleView = segmentedControl

        segmentedControl.rx.selectedSegmentIndex
            .distinctUntilChanged()
            .subscribe(onNext: { [weak self] index in
                self?.show(childAt: index)
            })
            .disposed(by: disposeBag)
    }

    private var current: UIViewController?

    private func show(childAt index: Int) {
        guard tabs.indices.contains(index) else { return }
        let next = tabs[index]
        guard next !== current else { return }

        if let current = current {
            current.willMove(toParent: nil)
            current.view.removeFromSuperview()
            current.removeFromParent()
        }
        addChild(next)
        next.view.frame = view.bounds
        next.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(next.view)
        next.didMove(toParent: self)
        current = next
    }
}
