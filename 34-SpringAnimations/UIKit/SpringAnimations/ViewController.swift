//
//  ViewController.swift
//  SpringAnimations
//
//  Tap the ball to bounce it with a spring animation. Two sliders set the
//  spring's damping and initial velocity; their `rx.value` streams feed the
//  labels and are combined with the taps to run the animation.
//

import UIKit
import RxSwift
import RxCocoa

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()

    private let ball: UIView = {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: 80, height: 80))
        view.backgroundColor = .systemPink
        view.layer.cornerRadius = 40
        return view
    }()

    private let tap = UITapGestureRecognizer()
    private let dampingSlider = ViewController.makeSlider(min: 0.1, max: 1, value: 0.3)
    private let velocitySlider = ViewController.makeSlider(min: 0, max: 20, value: 5)
    private let dampingLabel = UILabel()
    private let velocityLabel = UILabel()
    private var isUp = false

    private static func makeSlider(min: Float, max: Float, value: Float) -> UISlider {
        let slider = UISlider()
        slider.minimumValue = min
        slider.maximumValue = max
        slider.value = value
        return slider
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(ball)
        ball.addGestureRecognizer(tap)

        let controls = UIStackView(arrangedSubviews: [dampingLabel, dampingSlider, velocityLabel, velocitySlider])
        controls.axis = .vertical
        controls.spacing = 8
        controls.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(controls)
        NSLayoutConstraint.activate([
            controls.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            controls.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            controls.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
        ])

        let damping = dampingSlider.rx.value.map { CGFloat($0) }.share(replay: 1)
        let velocity = velocitySlider.rx.value.map { CGFloat($0) }.share(replay: 1)

        damping.map { String(format: "Damping: %.2f", $0) }
            .bind(to: dampingLabel.rx.text)
            .disposed(by: disposeBag)

        velocity.map { String(format: "Initial velocity: %.1f", $0) }
            .bind(to: velocityLabel.rx.text)
            .disposed(by: disposeBag)

        tap.rx.event
            .withLatestFrom(Observable.combineLatest(damping, velocity))
            .subscribe(onNext: { [weak self] spring in
                self?.bounce(damping: spring.0, velocity: spring.1)
            })
            .disposed(by: disposeBag)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        ball.center = target
    }

    private var target: CGPoint {
        let frame = view.safeAreaLayoutGuide.layoutFrame
        return CGPoint(x: frame.midX, y: isUp ? frame.minY + 80 : frame.midY + 40)
    }

    private func bounce(damping: CGFloat, velocity: CGFloat) {
        isUp.toggle()
        UIView.animate(withDuration: 1.2, delay: 0,
                       usingSpringWithDamping: damping,
                       initialSpringVelocity: velocity,
                       options: [.allowUserInteraction], animations: {
            self.ball.center = self.target
        })
    }
}
