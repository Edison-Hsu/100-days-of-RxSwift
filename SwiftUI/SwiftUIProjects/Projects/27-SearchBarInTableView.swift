//
//  27-SearchBarInTableView.swift
//  UIKit + RxSwift version: 27-SearchBarInTableView/SearchBarInTableView/ViewController.swift
//
//  UIKit set up a UISearchController and piped `searchBar.rx.text` through
//  `debounce`, `distinctUntilChanged` and a filter into the table. In SwiftUI
//  `.searchable` binds the text, and the filtered list is a computed property.
//

import SwiftUI

private let countries = [
    "Argentina", "Australia", "Austria", "Belgium", "Brazil", "Canada", "Chile", "China",
    "Colombia", "Denmark", "Egypt", "Finland", "France", "Germany", "Greece", "Iceland",
    "India", "Indonesia", "Ireland", "Italy", "Japan", "Kenya", "Malaysia", "Mexico",
    "Morocco", "Netherlands", "New Zealand", "Norway", "Peru", "Philippines", "Poland",
    "Portugal", "Singapore", "South Africa", "South Korea", "Spain", "Sweden",
    "Switzerland", "Thailand", "Turkey", "United Kingdom", "United States", "Vietnam",
]

struct SearchBarInTableView: View {
    @State private var query = ""

    private var results: [String] {
        let query = query.trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else { return countries }
        return countries.filter { $0.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        List(results, id: \.self) { country in
            Text(country)
        }
        .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Search countries")
        .overlay {
            if results.isEmpty {
                ContentUnavailableView.search(text: query)
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("\(results.count) of \(countries.count)").font(.headline)
            }
        }
    }
}

#Preview {
    NavigationStack { SearchBarInTableView() }
}
