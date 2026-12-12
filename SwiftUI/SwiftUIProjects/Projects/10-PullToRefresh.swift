//
//  10-PullToRefresh.swift
//  UIKit + RxSwift version: 10-PullToRefreshTableView/PullToRefreshTableView/ViewController.swift
//
//  UIKit added a UIRefreshControl, observed `.valueChanged` with RxSwift and
//  pushed new items into a relay. `refreshable` does the same with async/await.
//

import SwiftUI

struct PullToRefreshView: View {
    @State private var items = ["Milk", "Apples", "Ham", "Eggs"]

    private let refreshedItems = [
        "Fish", "Carrots", "Milk", "Apples", "Ham", "Eggs", "Bread", "Chicken", "Water",
    ]

    var body: some View {
        List(items, id: \.self) { item in
            Text(item)
        }
        .refreshable {
            // Stands in for a network request.
            try? await Task.sleep(for: .seconds(1))
            items = refreshedItems
        }
    }
}

#Preview {
    NavigationStack { PullToRefreshView() }
}
