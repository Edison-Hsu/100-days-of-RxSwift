//
//  ViewController.swift
//  ChangeDateAndTime
//
//  Shows a date and time. "Change" pushes a screen with a date picker; the
//  picker's value comes back as an Observable instead of through a delegate.
//

import UIKit
import RxSwift
import RxCocoa
import RxRelay

class ViewController: UIViewController {

    private let date = BehaviorRelay(value: Date())
    private let disposeBag = DisposeBag()

    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let timeLabel: UILabel = {
        let label = UILabel()
        label.font = .monospacedDigitSystemFont(ofSize: 48, weight: .light)
        label.textAlignment = .center
        return label
    }()

    private let changeButton = UIBarButtonItem(title: "Change", style: .plain, target: nil, action: nil)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationItem.rightBarButtonItem = changeButton

        let stack = UIStackView(arrangedSubviews: [dateLabel, timeLabel])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .full
        let timeFormatter = DateFormatter()
        timeFormatter.timeStyle = .short

        date.map { dateFormatter.string(from: $0) }
            .bind(to: dateLabel.rx.text)
            .disposed(by: disposeBag)

        date.map { timeFormatter.string(from: $0) }
            .bind(to: timeLabel.rx.text)
            .disposed(by: disposeBag)

        // Push the picker, then follow its value until it is popped.
        changeButton.rx.tap
            .flatMapLatest { [weak self] _ -> Observable<Date> in
                guard let self = self else { return .empty() }
                let picker = DatePickerViewController(date: self.date.value)
                self.navigationController?.pushViewController(picker, animated: true)
                return picker.selectedDate
            }
            .bind(to: date)
            .disposed(by: disposeBag)
    }
}

final class DatePickerViewController: UIViewController {

    private let datePicker = UIDatePicker()

    /// The picker's value, starting with the date it was opened with.
    /// Completes when this screen is deallocated.
    var selectedDate: Observable<Date> {
        datePicker.rx.date.asObservable()
    }

    init(date: Date) {
        super.init(nibName: nil, bundle: nil)
        datePicker.date = date
        title = "Set Date & Time"
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        datePicker.datePickerMode = .dateAndTime
        if #available(iOS 14.0, *) {
            datePicker.preferredDatePickerStyle = .inline
        }
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(datePicker)
        NSLayoutConstraint.activate([
            datePicker.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            datePicker.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            datePicker.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }
}
