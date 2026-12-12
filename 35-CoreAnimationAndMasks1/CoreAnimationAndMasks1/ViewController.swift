//
//  ViewController.swift
//  CoreAnimationAndMasks1
//
//  A launch-screen style reveal: a colorful picture is hidden behind a star
//  shaped mask (a CAShapeLayer). "Reveal" grows the star with a
//  CABasicAnimation on the mask's transform until it uncovers everything;
//  "Reset" shrinks it again. The two buttons are merged into one stream of
//  target scales.
//

import UIKit
import RxSwift
import RxCocoa

class ViewController: UIViewController {

    private let disposeBag = DisposeBag()
    private let pictureView = UIView()
    private let gradient = CAGradientLayer()
    private let mask = CAShapeLayer()
    private let revealButton = UIBarButtonItem(title: "Reveal", style: .plain, target: nil, action: nil)
    private let resetButton = UIBarButtonItem(title: "Reset", style: .plain, target: nil, action: nil)

    private let starSize: CGFloat = 120

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        navigationItem.rightBarButtonItem = revealButton
        navigationItem.leftBarButtonItem = resetButton

        gradient.colors = [UIColor.systemPink.cgColor, UIColor.systemOrange.cgColor,
                           UIColor.systemYellow.cgColor, UIColor.systemTeal.cgColor]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        pictureView.layer.addSublayer(gradient)

        let symbol = UIImageView(image: UIImage(systemName: "sparkles"))
        symbol.tintColor = .white
        symbol.contentMode = .scaleAspectFit
        symbol.translatesAutoresizingMaskIntoConstraints = false
        pictureView.addSubview(symbol)
        NSLayoutConstraint.activate([
            symbol.centerXAnchor.constraint(equalTo: pictureView.centerXAnchor),
            symbol.centerYAnchor.constraint(equalTo: pictureView.centerYAnchor),
            symbol.widthAnchor.constraint(equalToConstant: 160),
            symbol.heightAnchor.constraint(equalToConstant: 160),
        ])

        mask.path = ViewController.starPath(size: starSize).cgPath
        mask.bounds = CGRect(x: 0, y: 0, width: starSize, height: starSize)
        pictureView.layer.mask = mask

        pictureView.frame = view.bounds
        pictureView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(pictureView)

        Observable.merge(
            revealButton.rx.tap.map { [unowned self] in self.fullScale },
            resetButton.rx.tap.map { CGFloat(1) }
        )
        .subscribe(onNext: { [weak self] scale in self?.animateMask(to: scale) })
        .disposed(by: disposeBag)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        gradient.frame = pictureView.bounds
        mask.position = CGPoint(x: pictureView.bounds.midX, y: pictureView.bounds.midY)
        CATransaction.commit()
    }

    /// The scale at which the star covers the whole screen.
    private var fullScale: CGFloat {
        let diagonal = hypot(view.bounds.width, view.bounds.height)
        return diagonal / starSize * 2.5
    }

    private func animateMask(to scale: CGFloat) {
        let current = (mask.presentation()?.value(forKeyPath: "transform.scale") as? CGFloat) ?? 1
        let animation = CABasicAnimation(keyPath: "transform.scale")
        animation.fromValue = current
        animation.toValue = scale
        animation.duration = 0.8
        animation.timingFunction = CAMediaTimingFunction(controlPoints: 0.6, -0.3, 0.3, 1)
        // Set the final value on the model layer, then animate towards it.
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        mask.transform = CATransform3DMakeScale(scale, scale, 1)
        CATransaction.commit()
        mask.add(animation, forKey: "scale")
    }

    private static func starPath(size: CGFloat) -> UIBezierPath {
        let path = UIBezierPath()
        let center = CGPoint(x: size / 2, y: size / 2)
        let outer = size / 2
        let inner = outer * 0.45
        for point in 0..<10 {
            let radius = point.isMultiple(of: 2) ? outer : inner
            let angle = CGFloat(point) * .pi / 5 - .pi / 2
            let p = CGPoint(x: center.x + radius * cos(angle), y: center.y + radius * sin(angle))
            if point == 0 { path.move(to: p) } else { path.addLine(to: p) }
        }
        path.close()
        return path
    }
}
