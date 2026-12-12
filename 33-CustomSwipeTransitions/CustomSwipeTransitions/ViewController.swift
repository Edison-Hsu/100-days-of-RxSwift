//
//  ViewController.swift
//  CustomSwipeTransitions
//
//  Swipe left to go to the next card, right to go back. The swipes come from
//  `UISwipeGestureRecognizer.rx.event`, and the navigation controller uses a
//  custom animator: the old card shrinks and fades while the new one slides in.
//

import UIKit
import RxSwift
import RxCocoa

let cardColors: [UIColor] = [.systemRed, .systemOrange, .systemYellow, .systemGreen, .systemBlue, .systemPurple]

/// Slides the new screen in from the swipe side and shrinks the old one.
final class SlideAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    let isForward: Bool

    init(isForward: Bool) {
        self.isForward = isForward
    }

    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        0.45
    }

    func animateTransition(using context: UIViewControllerContextTransitioning) {
        guard let from = context.view(forKey: .from), let to = context.view(forKey: .to) else {
            context.completeTransition(false)
            return
        }
        let width = context.containerView.bounds.width
        to.frame = context.containerView.bounds
        if isForward {
            context.containerView.addSubview(to)
            to.transform = CGAffineTransform(translationX: width, y: 0)
        } else {
            context.containerView.insertSubview(to, belowSubview: from)
            to.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
            to.alpha = 0.5
        }
        UIView.animate(withDuration: transitionDuration(using: context), delay: 0,
                       options: .curveEaseInOut, animations: {
            if self.isForward {
                to.transform = .identity
                from.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
                from.alpha = 0.5
            } else {
                to.transform = .identity
                to.alpha = 1
                from.transform = CGAffineTransform(translationX: width, y: 0)
            }
        }, completion: { _ in
            from.transform = .identity
            from.alpha = 1
            context.completeTransition(!context.transitionWasCancelled)
        })
    }
}

final class CardViewController: UIViewController {
    let index: Int
    private let disposeBag = DisposeBag()

    init(index: Int) {
        self.index = index
        super.init(nibName: nil, bundle: nil)
        title = "Card \(index + 1)"
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = cardColors[index % cardColors.count]

        let label = UILabel()
        label.text = "\(index + 1)"
        label.font = .systemFont(ofSize: 120, weight: .black)
        label.textColor = .white
        let hint = UILabel()
        hint.text = "Swipe left for the next card, right to go back"
        hint.textColor = UIColor.white.withAlphaComponent(0.8)
        hint.numberOfLines = 0
        hint.textAlignment = .center
        let stack = UIStackView(arrangedSubviews: [label, hint])
        stack.axis = .vertical
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        let left = UISwipeGestureRecognizer()
        left.direction = .left
        let right = UISwipeGestureRecognizer()
        right.direction = .right
        view.addGestureRecognizer(left)
        view.addGestureRecognizer(right)

        left.rx.event
            .subscribe(onNext: { [weak self] _ in
                guard let self = self else { return }
                let next = CardViewController(index: self.index + 1)
                self.navigationController?.pushViewController(next, animated: true)
            })
            .disposed(by: disposeBag)

        right.rx.event
            .subscribe(onNext: { [weak self] _ in
                _ = self?.navigationController?.popViewController(animated: true)
            })
            .disposed(by: disposeBag)
    }
}

/// The root: holds the first card and is the navigation controller's
/// delegate, which hands out the custom animator.
class ViewController: UIViewController, UINavigationControllerDelegate {

    override func viewDidLoad() {
        super.viewDidLoad()
        let first = CardViewController(index: 0)
        addChild(first)
        first.view.frame = view.bounds
        first.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(first.view)
        first.didMove(toParent: self)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.delegate = self
        // The swipe-right gesture replaces the edge swipe.
        navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }

    func navigationController(_ navigationController: UINavigationController,
                              animationControllerFor operation: UINavigationController.Operation,
                              from fromVC: UIViewController,
                              to toVC: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        switch operation {
        case .push: return SlideAnimator(isForward: true)
        case .pop: return SlideAnimator(isForward: false)
        default: return nil
        }
    }
}
