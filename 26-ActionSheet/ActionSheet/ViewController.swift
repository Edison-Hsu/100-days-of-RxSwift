//
//  ViewController.swift
//  ActionSheet
//
//  A button shows an action sheet. The sheet is wrapped in an Observable that
//  emits the chosen action and completes, so the result can be chained like
//  any other event instead of being handled in each UIAlertAction closure.
//

import UIKit
import RxSwift
import RxCocoa

extension Reactive where Base: UIViewController {
    /// Presents an action sheet and emits the title of the tapped action, or
    /// nil for Cancel. Disposing the subscription dismisses the sheet.
    func actionSheet(title: String?, message: String?, actions: [String],
                     sourceView: UIView) -> Observable<String?> {
        Observable.create { [weak base] observer in
            let alert = UIAlertController(title: title, message: message, preferredStyle: .actionSheet)
            for action in actions {
                alert.addAction(UIAlertAction(title: action, style: .default) { _ in
                    observer.onNext(action)
                    observer.onCompleted()
                })
            }
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel) { _ in
                observer.onNext(nil)
                observer.onCompleted()
            })
            // On iPad an action sheet is a popover and needs an anchor.
            alert.popoverPresentationController?.sourceView = sourceView
            alert.popoverPresentationController?.sourceRect = sourceView.bounds
            base?.present(alert, animated: true)
            return Disposables.create {
                if alert.presentingViewController != nil {
                    alert.dismiss(animated: true)
                }
            }
        }
    }
}

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()

    private let button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Share Photo", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 20, weight: .semibold)
        return button
    }()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        label.text = "Nothing chosen yet"
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let stack = UIStackView(arrangedSubviews: [button, resultLabel])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])

        button.rx.tap
            .flatMapFirst { [unowned self] in
                self.rx.actionSheet(title: "Share this photo",
                                    message: "Choose where to send it",
                                    actions: ["Messages", "Mail", "Save to Photos"],
                                    sourceView: self.button)
            }
            .map { choice in choice.map { "You chose \($0)" } ?? "Cancelled" }
            .bind(to: resultLabel.rx.text)
            .disposed(by: disposeBag)
    }
}
