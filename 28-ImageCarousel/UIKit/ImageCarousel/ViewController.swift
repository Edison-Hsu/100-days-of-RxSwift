//
//  ViewController.swift
//  ImageCarousel
//
//  A horizontal carousel of cards that snaps to the nearest card. The cards
//  are bound with `rx.items`, and the caption under the carousel follows
//  `rx.contentOffset`.
//

import UIKit
import RxSwift
import RxCocoa

struct Slide {
    let title: String
    let subtitle: String
    let symbol: String
    let colors: [UIColor]
}

let slides = [
    Slide(title: "Sunrise", subtitle: "Start early", symbol: "sunrise.fill", colors: [.systemOrange, .systemPink]),
    Slide(title: "Ocean", subtitle: "Dive in", symbol: "tortoise.fill", colors: [.systemTeal, .systemBlue]),
    Slide(title: "Forest", subtitle: "Take a walk", symbol: "leaf.fill", colors: [.systemGreen, .systemTeal]),
    Slide(title: "Night", subtitle: "Look up", symbol: "moon.stars.fill", colors: [.systemIndigo, .systemPurple]),
    Slide(title: "Storm", subtitle: "Stay inside", symbol: "cloud.bolt.rain.fill", colors: [.systemGray, .systemIndigo]),
]

/// A flow layout that stops scrolling with a card centered.
final class SnappingLayout: UICollectionViewFlowLayout {
    override func targetContentOffset(forProposedContentOffset proposed: CGPoint,
                                      withScrollingVelocity velocity: CGPoint) -> CGPoint {
        guard let collectionView = collectionView else { return proposed }
        let pageWidth = itemSize.width + minimumLineSpacing
        let current = (collectionView.contentOffset.x / pageWidth).rounded()
        var target = (proposed.x / pageWidth).rounded()
        // One card per swipe, at most.
        target = min(max(target, current - 1), current + 1)
        let maxIndex = CGFloat(collectionView.numberOfItems(inSection: 0) - 1)
        target = min(max(target, 0), maxIndex)
        return CGPoint(x: target * pageWidth, y: proposed.y)
    }
}

final class SlideCell: UICollectionViewCell {
    static let identifier = "SlideCell"

    private let gradient = CAGradientLayer()
    private let imageView = UIImageView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 20
        contentView.layer.masksToBounds = true
        contentView.layer.addSublayer(gradient)
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)

        imageView.tintColor = .white
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(imageView)
        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            imageView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.4),
            imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradient.frame = contentView.bounds
    }

    func configure(with slide: Slide) {
        gradient.colors = slide.colors.map { $0.cgColor }
        imageView.image = UIImage(systemName: slide.symbol)
    }
}

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()
    private let layout = SnappingLayout()
    private lazy var collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.decelerationRate = .fast
        collectionView.register(SlideCell.self, forCellWithReuseIdentifier: SlideCell.identifier)

        let captions = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        captions.axis = .vertical
        captions.spacing = 4

        let stack = UIStackView(arrangedSubviews: [collectionView, captions])
        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            collectionView.heightAnchor.constraint(equalToConstant: 360),
        ])

        Observable.just(slides)
            .bind(to: collectionView.rx.items(cellIdentifier: SlideCell.identifier,
                                              cellType: SlideCell.self)) { _, slide, cell in
                cell.configure(with: slide)
            }
            .disposed(by: disposeBag)

        let currentSlide = collectionView.rx.contentOffset
            .map { [unowned self] offset -> Int in
                let pageWidth = self.layout.itemSize.width + self.layout.minimumLineSpacing
                guard pageWidth > 0 else { return 0 }
                return min(max(Int((offset.x / pageWidth).rounded()), 0), slides.count - 1)
            }
            .distinctUntilChanged()
            .map { slides[$0] }
            .share(replay: 1)

        currentSlide.map { $0.title }
            .bind(to: titleLabel.rx.text)
            .disposed(by: disposeBag)

        currentSlide.map { $0.subtitle }
            .bind(to: subtitleLabel.rx.text)
            .disposed(by: disposeBag)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // Cards are 75% of the width, with the next card peeking in.
        let width = floor(view.bounds.width * 0.75)
        if layout.itemSize.width != width {
            layout.itemSize = CGSize(width: width, height: 340)
            let inset = (view.bounds.width - width) / 2
            layout.sectionInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        }
    }
}
