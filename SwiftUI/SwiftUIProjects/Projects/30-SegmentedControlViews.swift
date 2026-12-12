//
//  30-SegmentedControlViews.swift
//  UIKit + RxSwift version: 30-SegmentedControlViews/SegmentedControlViews/ViewController.swift
//
//  UIKit subscribed to `rx.selectedSegmentIndex` and swapped child view
//  controllers by hand (addChild, didMove, removeFromParent). A segmented
//  Picker bound to an enum, and a switch over it, is all SwiftUI needs.
//

import SwiftUI

private enum SegmentTab: String, CaseIterable, Identifiable {
    case recent = "Recent", favorites = "Favorites", all = "All"
    var id: Self { self }
}

struct SegmentedControlViewsView: View {
    @State private var tab = SegmentTab.recent

    var body: some View {
        Group {
            switch tab {
            case .recent:
                List(["Called Anna", "Messaged Ben", "Called Carla", "Missed call from Dan"], id: \.self) {
                    Text($0)
                }
            case .favorites:
                ContentUnavailableView("You have 3 favorites", systemImage: "star.circle.fill")
                    .symbolRenderingMode(.multicolor)
            case .all:
                List(["Anna", "Ben", "Carla", "Dan", "Eve", "Frank", "Grace", "Hugo"], id: \.self) {
                    Text($0)
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Picker("Show", selection: $tab) {
                    ForEach(SegmentTab.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
                .fixedSize()
            }
        }
    }
}

#Preview {
    NavigationStack { SegmentedControlViewsView() }
}
