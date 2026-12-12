//
//  ViewController.swift
//  StretchyHeader
//
//  A table with a big header picture. Pull down and the header stretches to
//  fill the gap instead of leaving white space; scroll up and it collapses
//  with a little parallax. The header's frame is computed from
//  `tableView.rx.contentOffset`.
//

import UIKit
import RxSwift
import RxCocoa

class ViewController: UITableViewController {

    private let disposeBag = DisposeBag()
    private let headerHeight: CGFloat = 300
    private let headerView = UIView()
    private let gradient = CAGradientLayer()

    private let rows = (1...30).map { "Row \($0)" }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = nil
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView.contentInsetAdjustmentBehavior = .never

        // The header lives in the scroll view, above the first row, and is
        // kept out of the table's own header so it can be resized freely.
        gradient.colors = [UIColor.systemIndigo.cgColor, UIColor.systemPink.cgColor, UIColor.systemOrange.cgColor]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        headerView.layer.addSublayer(gradient)
        headerView.clipsToBounds = true

        let symbol = UIImageView(image: UIImage(systemName: "mountain.2.fill"))
        symbol.tintColor = UIColor.white.withAlphaComponent(0.9)
        symbol.contentMode = .scaleAspectFit
        symbol.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(symbol)
        NSLayoutConstraint.activate([
            symbol.centerXAnchor.constraint(equalTo: headerView.centerXAnchor),
            symbol.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            symbol.widthAnchor.constraint(equalToConstant: 120),
            symbol.heightAnchor.constraint(equalToConstant: 120),
        ])
        tableView.addSubview(headerView)
        tableView.contentInset = UIEdgeInsets(top: headerHeight, left: 0, bottom: 0, right: 0)
        tableView.contentOffset = CGPoint(x: 0, y: -headerHeight)

        Observable.just(rows)
            .bind(to: tableView.rx.items(cellIdentifier: "Cell")) { _, row, cell in
                cell.textLabel?.text = row
            }
            .disposed(by: disposeBag)

        tableView.rx.contentOffset
            .map { [headerHeight] offset -> CGRect in
                // Pulled down past the top: grow to reach the top edge.
                // Scrolled up: move at half speed for a parallax effect.
                let pulled = -offset.y
                if pulled >= headerHeight {
                    return CGRect(x: 0, y: offset.y, width: 0, height: pulled)
                }
                let hidden = min(headerHeight - pulled, headerHeight)
                return CGRect(x: 0, y: -headerHeight + hidden / 2, width: 0, height: headerHeight - hidden / 2)
            }
            .subscribe(onNext: { [weak self] frame in
                guard let self = self else { return }
                var frame = frame
                frame.size.width = self.tableView.bounds.width
                self.layoutHeader(frame)
            })
            .disposed(by: disposeBag)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    private func layoutHeader(_ frame: CGRect) {
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        headerView.frame = frame
        gradient.frame = headerView.bounds
        CATransaction.commit()
        tableView.sendSubviewToBack(headerView)
    }
}
