//
//  ViewController.swift
//  BasicAnimation
//
//  Five buttons, each animating a square with UIView.animate. The button
//  taps are mapped to an Animation value and merged into one stream, so one
//  subscriber runs every animation.
//

import UIKit
import RxSwift
import RxCocoa

enum Animation: String, CaseIterable {
    case move = "Move", scale = "Scale", rotate = "Rotate", fade = "Fade", color = "Color"
}

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()

    private let square: UIView = {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: 120, height: 120))
        view.backgroundColor = .systemBlue
        view.layer.cornerRadius = 16
        return view
    }()

    private let buttons: [UIButton] = Animation.allCases.map { animation in
        let button = UIButton(type: .system)
        button.setTitle(animation.rawValue, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        return button
    }

    private var isMoved = false
    private var isScaled = false
    private var rotation: CGFloat = 0
    private var colorIndex = 0
    private let colors: [UIColor] = [.systemBlue, .systemPink, .systemGreen, .systemOrange]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(square)

        let buttonRow = UIStackView(arrangedSubviews: buttons)
        buttonRow.distribution = .fillEqually
        buttonRow.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(buttonRow)
        NSLayoutConstraint.activate([
            buttonRow.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            buttonRow.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            buttonRow.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
        ])

        let taps = zip(Animation.allCases, buttons).map { animation, button in
            button.rx.tap.map { animation }
        }
        Observable.merge(taps)
            .subscribe(onNext: { [weak self] in self?.run($0) })
            .disposed(by: disposeBag)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // `center` animates; the transform keeps scale and rotation.
        square.center = targetCenter
    }

    private var targetCenter: CGPoint {
        let bounds = view.safeAreaLayoutGuide.layoutFrame
        return CGPoint(x: bounds.midX, y: isMoved ? bounds.minY + 100 : bounds.midY)
    }

    private func run(_ animation: Animation) {
        switch animation {
        case .move:
            isMoved.toggle()
            UIView.animate(withDuration: 0.5) {
                self.square.center = self.targetCenter
            }
        case .scale:
            isScaled.toggle()
            UIView.animate(withDuration: 0.4) { self.applyTransform() }
        case .rotate:
            rotation += .pi / 2
            UIView.animate(withDuration: 0.4) { self.applyTransform() }
        case .fade:
            UIView.animate(withDuration: 0.3, animations: {
                self.square.alpha = 0
            }, completion: { _ in
                UIView.animate(withDuration: 0.3) { self.square.alpha = 1 }
            })
        case .color:
            colorIndex = (colorIndex + 1) % colors.count
            UIView.animate(withDuration: 0.4) {
                self.square.backgroundColor = self.colors[self.colorIndex]
            }
        }
    }

    private func applyTransform() {
        let scale: CGFloat = isScaled ? 1.6 : 1
        square.transform = CGAffineTransform(rotationAngle: rotation).scaledBy(x: scale, y: scale)
    }
}
