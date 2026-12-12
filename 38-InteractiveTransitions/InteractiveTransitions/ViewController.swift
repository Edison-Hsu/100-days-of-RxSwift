//
//  ViewController.swift
//  InteractiveTransitions
//
//  "Open" presents a sheet that slides up. Drag it down to dismiss: the
//  dismissal follows your finger through a UIPercentDrivenInteractiveTransition,
//  which is updated from `UIPanGestureRecognizer.rx.event`. Let go past the
//  middle (or flick down) and it finishes, otherwise it springs back.
//

import UIKit
import RxSwift
import RxCocoa

/// Slides the sheet up when presenting and down when dismissing.
final class SlideUpAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    var isPresenting = true

    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        0.4
    }

    func animateTransition(using context: UIViewControllerContextTransitioning) {
        let key: UITransitionContextViewKey = isPresenting ? .to : .from
        guard let sheet = context.view(forKey: key) else {
            context.completeTransition(false)
            return
        }
        let container = context.containerView
        let offscreen = CGAffineTransform(translationX: 0, y: container.bounds.height)
        if isPresenting {
            sheet.frame = container.bounds
            container.addSubview(sheet)
            sheet.transform = offscreen
        }
        UIView.animate(withDuration: transitionDuration(using: context), delay: 0,
                       options: .curveLinear, animations: {
            sheet.transform = self.isPresenting ? .identity : offscreen
        }, completion: { _ in
            let finished = !context.transitionWasCancelled
            if !finished { sheet.transform = .identity }
            context.completeTransition(finished)
        })
    }
}

final class SheetViewController: UIViewController {
    let pan = UIPanGestureRecognizer()
    /// Holds subscriptions that should end when the sheet goes away.
    let disposeBag = DisposeBag()

    init() {
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .custom
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemIndigo
        view.addGestureRecognizer(pan)

        let handle = UIView()
        handle.backgroundColor = UIColor.white.withAlphaComponent(0.6)
        handle.layer.cornerRadius = 3
        let label = UILabel()
        label.text = "Drag down to close"
        label.textColor = .white
        label.font = .systemFont(ofSize: 22, weight: .semibold)
        for subview in [handle, label] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            handle.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            handle.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            handle.widthAnchor.constraint(equalToConstant: 44),
            handle.heightAnchor.constraint(equalToConstant: 6),
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }
}

class ViewController: UIViewController, UIViewControllerTransitioningDelegate {

    private let disposeBag = DisposeBag()
    private let animator = SlideUpAnimator()
    private var interaction: UIPercentDrivenInteractiveTransition?

    private let openButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Open", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 22, weight: .semibold)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(openButton)
        NSLayoutConstraint.activate([
            openButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            openButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])

        openButton.rx.tap
            .subscribe(onNext: { [weak self] in self?.openSheet() })
            .disposed(by: disposeBag)
    }

    private func openSheet() {
        let sheet = SheetViewController()
        sheet.transitioningDelegate = self

        sheet.pan.rx.event
            .subscribe(onNext: { [weak self, weak sheet] pan in
                guard let self = self, let sheet = sheet else { return }
                self.handle(pan, on: sheet)
            })
            .disposed(by: sheet.disposeBag)

        present(sheet, animated: true)
    }

    private func handle(_ pan: UIPanGestureRecognizer, on sheet: UIViewController) {
        let height = max(sheet.view.bounds.height, 1)
        let translation = pan.translation(in: sheet.view).y
        let progress = min(max(translation / height, 0), 1)

        switch pan.state {
        case .began:
            interaction = UIPercentDrivenInteractiveTransition()
            sheet.dismiss(animated: true)
        case .changed:
            interaction?.update(progress)
        case .ended:
            let velocity = pan.velocity(in: sheet.view).y
            if progress > 0.5 || velocity > 800 {
                interaction?.finish()
            } else {
                interaction?.cancel()
            }
            interaction = nil
        default:
            interaction?.cancel()
            interaction = nil
        }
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

    func interactionControllerForDismissal(using animator: UIViewControllerAnimatedTransitioning)
        -> UIViewControllerInteractiveTransitioning? {
        interaction
    }
}
