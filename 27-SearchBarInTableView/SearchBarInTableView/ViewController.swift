//
//  ViewController.swift
//  SearchBarInTableView
//
//  A table of countries with a search bar in the navigation bar. The search
//  text is debounced, filters the list and is bound straight to the table.
//

import UIKit
import RxSwift
import RxCocoa

let countries = [
    "Argentina", "Australia", "Austria", "Belgium", "Brazil", "Canada", "Chile", "China",
    "Colombia", "Denmark", "Egypt", "Finland", "France", "Germany", "Greece", "Iceland",
    "India", "Indonesia", "Ireland", "Italy", "Japan", "Kenya", "Malaysia", "Mexico",
    "Morocco", "Netherlands", "New Zealand", "Norway", "Peru", "Philippines", "Poland",
    "Portugal", "Singapore", "South Africa", "South Korea", "Spain", "Sweden",
    "Switzerland", "Thailand", "Turkey", "United Kingdom", "United States", "Vietnam",
]

class ViewController: UITableViewController {

    private let disposeBag = DisposeBag()
    private let searchController = UISearchController(searchResultsController: nil)

    override func viewDidLoad() {
        super.viewDidLoad()
        // The Rx binding below is the table's data source.
        tableView.dataSource = nil
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")

        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search countries"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true

        let results = searchController.searchBar.rx.text.orEmpty
            .debounce(.milliseconds(250), scheduler: MainScheduler.instance)
            .distinctUntilChanged()
            .map { query -> [String] in
                let query = query.trimmingCharacters(in: .whitespaces)
                guard !query.isEmpty else { return countries }
                return countries.filter { $0.localizedCaseInsensitiveContains(query) }
            }
            .startWith(countries)
            .share(replay: 1)

        results
            .bind(to: tableView.rx.items(cellIdentifier: "Cell")) { _, country, cell in
                cell.textLabel?.text = country
            }
            .disposed(by: disposeBag)

        results
            .map { "\($0.count) of \(countries.count)" }
            .bind(to: navigationItem.rx.title)
            .disposed(by: disposeBag)

        tableView.rx.itemSelected
            .subscribe(onNext: { [weak self] indexPath in
                self?.tableView.deselectRow(at: indexPath, animated: true)
            })
            .disposed(by: disposeBag)
    }
}
