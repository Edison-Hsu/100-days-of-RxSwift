//
//  ViewController.swift
//  CustomSearchResults
//
//  A UISearchController with its own results screen. The search bar's text
//  is debounced and turned into results with `flatMapLatest` over a fake
//  "search request", so a slow old request never overwrites a newer one.
//  The results screen highlights the matching part of each name.
//

import UIKit
import RxSwift
import RxCocoa

struct Fruit {
    let name: String
    let emoji: String
}

let fruits = [
    Fruit(name: "Apple", emoji: "🍎"), Fruit(name: "Apricot", emoji: "🍑"),
    Fruit(name: "Avocado", emoji: "🥑"), Fruit(name: "Banana", emoji: "🍌"),
    Fruit(name: "Blueberry", emoji: "🫐"), Fruit(name: "Cherry", emoji: "🍒"),
    Fruit(name: "Coconut", emoji: "🥥"), Fruit(name: "Grape", emoji: "🍇"),
    Fruit(name: "Green Apple", emoji: "🍏"), Fruit(name: "Kiwi", emoji: "🥝"),
    Fruit(name: "Lemon", emoji: "🍋"), Fruit(name: "Mango", emoji: "🥭"),
    Fruit(name: "Melon", emoji: "🍈"), Fruit(name: "Orange", emoji: "🍊"),
    Fruit(name: "Peach", emoji: "🍑"), Fruit(name: "Pear", emoji: "🍐"),
    Fruit(name: "Pineapple", emoji: "🍍"), Fruit(name: "Strawberry", emoji: "🍓"),
    Fruit(name: "Tomato", emoji: "🍅"), Fruit(name: "Watermelon", emoji: "🍉"),
]

/// Stands in for a network search: answers after a short delay.
func search(_ query: String) -> Observable<[Fruit]> {
    let results = fruits.filter { $0.name.localizedCaseInsensitiveContains(query) }
    return Observable.just(results)
        .delay(.milliseconds(300), scheduler: MainScheduler.instance)
}

/// The custom results screen, shown by the search controller over the list.
final class ResultsViewController: UITableViewController {

    let results = BehaviorSubject<(query: String, fruits: [Fruit])>(value: ("", []))
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = nil
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView.keyboardDismissMode = .onDrag

        let emptyLabel = UILabel()
        emptyLabel.text = "No fruit found"
        emptyLabel.textAlignment = .center
        emptyLabel.textColor = .secondaryLabel
        tableView.backgroundView = emptyLabel

        results
            .map { result in result.fruits.map { (result.query, $0) } }
            .bind(to: tableView.rx.items(cellIdentifier: "Cell")) { _, element, cell in
                let (query, fruit) = element
                let text = NSMutableAttributedString(string: "\(fruit.emoji)  \(fruit.name)")
                let range = (text.string as NSString).range(of: query, options: .caseInsensitive)
                if range.location != NSNotFound {
                    text.addAttributes([.font: UIFont.boldSystemFont(ofSize: 17),
                                        .foregroundColor: UIColor.systemOrange], range: range)
                }
                cell.textLabel?.attributedText = text
            }
            .disposed(by: disposeBag)

        results
            .map { !$0.fruits.isEmpty || $0.query.isEmpty }
            .bind(to: emptyLabel.rx.isHidden)
            .disposed(by: disposeBag)
    }
}

class ViewController: UITableViewController {

    private let disposeBag = DisposeBag()
    private let resultsController = ResultsViewController()
    private lazy var searchController = UISearchController(searchResultsController: resultsController)

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = nil
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")

        searchController.searchBar.placeholder = "Search fruit"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true

        Observable.just(fruits)
            .bind(to: tableView.rx.items(cellIdentifier: "Cell")) { _, fruit, cell in
                cell.textLabel?.text = "\(fruit.emoji)  \(fruit.name)"
            }
            .disposed(by: disposeBag)

        searchController.searchBar.rx.text.orEmpty
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .debounce(.milliseconds(250), scheduler: MainScheduler.instance)
            .distinctUntilChanged()
            .flatMapLatest { query -> Observable<(query: String, fruits: [Fruit])> in
                guard !query.isEmpty else { return .just((query: query, fruits: [])) }
                return search(query).map { (query: query, fruits: $0) }
            }
            .bind(to: resultsController.results)
            .disposed(by: disposeBag)
    }
}
