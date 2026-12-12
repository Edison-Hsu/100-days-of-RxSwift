//
//  ViewController.swift
//  CoreAnimationAndMasks2
//
//  Two more Core Animation tricks:
//  - "slide to unlock" text: a moving CAGradientLayer masked by a CATextLayer,
//    animated forever with a CABasicAnimation on the gradient's locations;
//  - a progress ring: a CAShapeLayer whose `strokeEnd` is bound to a
//    slider's `rx.value` through a custom Binder.
//

import UIKit
import RxSwift
import RxCocoa

extension Reactive where Base: CAShapeLayer {
    /// Sets `strokeEnd` without the implicit animation lagging behind the slider.
    var strokeEnd: Binder<CGFloat> {
        Binder(base) { layer, value in
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            layer.strokeEnd = value
            CATransaction.commit()
        }
    }
}

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()

    private let shimmerView = UIView()
    private let shimmerGradient = CAGradientLayer()
    private let textMask = CATextLayer()

    private let ringView = UIView()
    private let trackLayer = CAShapeLayer()
    private let progressLayer = CAShapeLayer()
    private let percentLabel = UILabel()
    private let slider = UISlider()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black

        // Shimmering text.
        shimmerGradient.colors = [UIColor.darkGray.cgColor, UIColor.white.cgColor, UIColor.darkGray.cgColor]
        shimmerGradient.startPoint = CGPoint(x: 0, y: 0.5)
        shimmerGradient.endPoint = CGPoint(x: 1, y: 0.5)
        shimmerGradient.locations = [0, 0.1, 0.2]
        shimmerView.layer.addSublayer(shimmerGradient)

        textMask.string = "slide to unlock >"
        textMask.font = UIFont.systemFont(ofSize: 28, weight: .light)
        textMask.fontSize = 28
        textMask.alignmentMode = .center
        textMask.contentsScale = UIScreen.main.scale
        shimmerGradient.mask = textMask

        let shimmer = CABasicAnimation(keyPath: "locations")
        shimmer.fromValue = [-0.2, -0.1, 0]
        shimmer.toValue = [1, 1.1, 1.2]
        shimmer.duration = 2
        shimmer.repeatCount = .infinity
        shimmerGradient.add(shimmer, forKey: "shimmer")

        // Progress ring.
        for layer in [trackLayer, progressLayer] {
            layer.fillColor = UIColor.clear.cgColor
            layer.lineWidth = 16
            layer.lineCap = .round
            ringView.layer.addSublayer(layer)
        }
        trackLayer.strokeColor = UIColor.white.withAlphaComponent(0.15).cgColor
        progressLayer.strokeColor = UIColor.systemGreen.cgColor

        percentLabel.font = .monospacedDigitSystemFont(ofSize: 32, weight: .bold)
        percentLabel.textColor = .white
        percentLabel.textAlignment = .center
        slider.value = 0.6

        for subview in [shimmerView, ringView, percentLabel, slider] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            shimmerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            shimmerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            shimmerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            shimmerView.heightAnchor.constraint(equalToConstant: 44),

            ringView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            ringView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 20),
            ringView.widthAnchor.constraint(equalToConstant: 200),
            ringView.heightAnchor.constraint(equalToConstant: 200),

            percentLabel.centerXAnchor.constraint(equalTo: ringView.centerXAnchor),
            percentLabel.centerYAnchor.constraint(equalTo: ringView.centerYAnchor),

            slider.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            slider.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            slider.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -32),
        ])

        let progress = slider.rx.value.map { CGFloat($0) }.share(replay: 1)

        progress
            .bind(to: progressLayer.rx.strokeEnd)
            .disposed(by: disposeBag)

        progress
            .map { "\(Int(($0 * 100).rounded()))%" }
            .bind(to: percentLabel.rx.text)
            .disposed(by: disposeBag)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        shimmerGradient.frame = shimmerView.bounds
        textMask.frame = CGRect(x: 0, y: 4, width: shimmerView.bounds.width, height: 40)

        let ring = UIBezierPath(arcCenter: CGPoint(x: ringView.bounds.midX, y: ringView.bounds.midY),
                                radius: ringView.bounds.width / 2 - 8,
                                startAngle: -.pi / 2, endAngle: .pi * 1.5, clockwise: true)
        trackLayer.path = ring.cgPath
        progressLayer.path = ring.cgPath
        CATransaction.commit()
    }
}
