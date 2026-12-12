//
//  ViewController.swift
//  ScrollViews
//
//  Three full-screen pages side by side in a paging UIScrollView. The page
//  control follows `rx.contentOffset`, and tapping the page control scrolls
//  to the page through `rx.controlEvent(.valueChanged)`.
//

import UIKit
import RxSwift
import RxCocoa

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()
    private let scrollView = UIScrollView()
    private let pageControl = UIPageControl()

    private let pages: [(title: String, symbol: String, color: UIColor)] = [
        ("Chats", "message.fill", .systemBlue),
        ("Camera", "camera.fill", .systemYellow),
        ("Stories", "person.2.fill", .systemPurple),
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        scrollView.isPagingEnabled = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        pageControl.numberOfPages = pages.count
        pageControl.currentPageIndicatorTintColor = .label
        pageControl.pageIndicatorTintColor = .tertiaryLabel
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pageControl)

        let content = UIStackView(arrangedSubviews: pages.map(makePage))
        content.axis = .horizontal
        content.distribution = .fillEqually
        content.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(content)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            content.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            content.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            content.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            content.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            content.heightAnchor.constraint(equalTo: scrollView.frameLayoutGuide.heightAnchor),
            content.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor,
                                           multiplier: CGFloat(pages.count)),

            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pageControl.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
        ])

        // Scrolling moves the page control and changes the title.
        let currentPage = scrollView.rx.contentOffset
            .map { [weak self] offset -> Int in
                guard let width = self?.scrollView.bounds.width, width > 0 else { return 0 }
                return Int((offset.x / width).rounded())
            }
            .distinctUntilChanged()
            .share(replay: 1)

        currentPage
            .bind(to: pageControl.rx.currentPage)
            .disposed(by: disposeBag)

        currentPage
            .map { [pages] in pages[min(max($0, 0), pages.count - 1)].title }
            .bind(to: rx.title)
            .disposed(by: disposeBag)

        // Tapping the page control scrolls.
        pageControl.rx.controlEvent(.valueChanged)
            .map { [unowned self] in self.pageControl.currentPage }
            .subscribe(onNext: { [weak self] page in
                guard let self = self else { return }
                let x = CGFloat(page) * self.scrollView.bounds.width
                self.scrollView.setContentOffset(CGPoint(x: x, y: 0), animated: true)
            })
            .disposed(by: disposeBag)
    }

    private func makePage(_ page: (title: String, symbol: String, color: UIColor)) -> UIView {
        let view = UIView()
        view.backgroundColor = page.color
        let imageView = UIImageView(image: UIImage(systemName: page.symbol))
        imageView.tintColor = .white
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(imageView)
        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 96),
            imageView.heightAnchor.constraint(equalToConstant: 96),
        ])
        return view
    }
}
