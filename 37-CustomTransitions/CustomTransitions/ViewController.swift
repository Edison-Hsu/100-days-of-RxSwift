//
//  ViewController.swift
//  CustomTransitions
//
//  Tapping a colored circle presents a full-screen detail that grows out of
//  that circle, and shrinks back into it when closed. The animation is a
//  CAShapeLayer mask whose path animates from the circle to a circle that
//  covers the screen, handed to UIKit through a transitioning delegate.
//

import UIKit
import RxSwift
import RxCocoa

/// Animates a circular reveal (present) or collapse (dismiss) from `origin`.
final class CircleRevealAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    var origin = CGRect.zero
    var isPresenting = true

    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        0.5
    }

    func animateTransition(using context: UIViewControllerContextTransitioning) {
        let key: UITransitionContextViewKey = isPresenting ? .to : .from
        guard let detail = context.view(forKey: key) else {
            context.completeTransition(false)
            return
        }
        let container = context.containerView
        if isPresenting {
            detail.frame = container.bounds
            container.addSubview(detail)
        }

        let small = UIBezierPath(ovalIn: origin)
        let radius = hypot(container.bounds.width, container.bounds.height)
        let big = UIBezierPath(ovalIn: origin.insetBy(dx: -radius, dy: -radius))

        let mask = CAShapeLayer()
        mask.path = (isPresenting ? big : small).cgPath
        detail.layer.mask = mask

        let animation = CABasicAnimation(keyPath: "path")
        animation.fromValue = (isPresenting ? small : big).cgPath
        animation.toValue = (isPresenting ? big : small).cgPath
        animation.duration = transitionDuration(using: context)
        animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            detail.layer.mask = nil
            context.completeTransition(!context.transitionWasCancelled)
        }
        mask.add(animation, forKey: "path")
        CATransaction.commit()
    }
}

final class DetailViewController: UIViewController {
    private let color: UIColor
    private let name: String
    private let disposeBag = DisposeBag()

    init(color: UIColor, name: String) {
        self.color = color
        self.name = name
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .custom
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = color

        let label = UILabel()
        label.text = name
        label.font = .systemFont(ofSize: 44, weight: .heavy)
        label.textColor = .white
        let close = UIButton(type: .system)
        close.setTitle("Close", for: .normal)
        close.setTitleColor(.white, for: .normal)
        close.titleLabel?.font = .systemFont(ofSize: 20, weight: .semibold)

        let stack = UIStackView(arrangedSubviews: [label, close])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])

        close.rx.tap
            .subscribe(onNext: { [weak self] in self?.dismiss(animated: true) })
            .disposed(by: disposeBag)
    }
}

class ViewController: UIViewController, UIViewControllerTransitioningDelegate {

    private let disposeBag = DisposeBag()
    private let animator = CircleRevealAnimator()

    private let items: [(name: String, color: UIColor)] = [
        ("Red", .systemRed), ("Orange", .systemOrange), ("Green", .systemGreen),
        ("Teal", .systemTeal), ("Blue", .systemBlue), ("Purple", .systemPurple),
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let buttons = items.map { item -> UIButton in
            let button = UIButton(type: .custom)
            button.backgroundColor = item.color
            button.layer.cornerRadius = 40
            button.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                button.widthAnchor.constraint(equalToConstant: 80),
                button.heightAnchor.constraint(equalToConstant: 80),
            ])
            return button
        }

        let rows = stride(from: 0, to: buttons.count, by: 2).map { start -> UIStackView in
            let row = UIStackView(arrangedSubviews: Array(buttons[start..<min(start + 2, buttons.count)]))
            row.spacing = 40
            return row
        }
        let grid = UIStackView(arrangedSubviews: rows)
        grid.axis = .vertical
        grid.spacing = 40
        grid.alignment = .center
        grid.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(grid)
        NSLayoutConstraint.activate([
            grid.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            grid.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])

        let taps = buttons.enumerated().map { index, button in
            button.rx.tap.map { index }
        }
        Observable.merge(taps)
            .subscribe(onNext: { [weak self] index in
                guard let self = self else { return }
                let button = buttons[index]
                self.animator.origin = button.convert(button.bounds, to: self.view)
                let detail = DetailViewController(color: self.items[index].color, name: self.items[index].name)
                detail.transitioningDelegate = self
                self.present(detail, animated: true)
            })
            .disposed(by: disposeBag)
    }

    func animationController(forPresented presented: UIViewController, presenting: UIViewController,
                             source: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        animator.isPresenting = true
        return animator
    }

    func animationController(forDismissed dismissed: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        animator.isPresenting = false
        return animator
    }
}
