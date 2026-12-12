//
//  31-CustomSearchResults.swift
//  UIKit + RxSwift version: 31-CustomSearchResults/CustomSearchResults/ViewController.swift
//
//  UIKit gave the UISearchController its own results view controller and fed
//  it with `debounce` + `flatMapLatest` over a fake search request, so an old
//  slow answer never replaced a newer one. `.task(id: query)` gives the same
//  guarantee: a new query cancels the running task, sleep included.
//

import SwiftUI

private struct Fruit: Identifiable {
    let name: String
    let emoji: String
    var id: String { name }
}

private let fruits = [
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

struct CustomSearchResultsView: View {
    @State private var query = ""
    @State private var results: [Fruit] = []
    @State private var isSearching = false

    private var trimmedQuery: String { query.trimmingCharacters(in: .whitespaces) }

    var body: some View {
        List {
            if trimmedQuery.isEmpty {
                ForEach(fruits) { fruit in
                    Text("\(fruit.emoji)  \(fruit.name)")
                }
            } else {
                // The custom results: matches with the query highlighted.
                ForEach(results) { fruit in
                    Text("\(fruit.emoji)  ") + highlighted(fruit.name)
                }
            }
        }
        .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Search fruit")
        .overlay {
            if !trimmedQuery.isEmpty && results.isEmpty && !isSearching {
                ContentUnavailableView.search(text: trimmedQuery)
            }
        }
        .task(id: trimmedQuery) {
            let query = trimmedQuery
            guard !query.isEmpty else {
                results = []
                return
            }
            isSearching = true
            defer { isSearching = false }
            // Debounce, then the "request".
            do {
                try await Task.sleep(for: .milliseconds(550))
            } catch {
                return
            }
            results = fruits.filter { $0.name.localizedCaseInsensitiveContains(query) }
        }
    }

    private func highlighted(_ name: String) -> Text {
        guard let range = name.range(of: trimmedQuery, options: .caseInsensitive) else {
            return Text(name)
        }
        return Text(name[..<range.lowerBound])
            + Text(name[range]).bold().foregroundColor(.orange)
            + Text(name[range.upperBound...])
    }
}

#Preview {
    NavigationStack { CustomSearchResultsView() }
}
