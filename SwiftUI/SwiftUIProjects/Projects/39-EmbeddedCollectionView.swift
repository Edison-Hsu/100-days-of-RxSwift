//
//  39-EmbeddedCollectionView.swift
//  UIKit + RxSwift version: 39-EmbeddedCollectionView/EmbeddedCollectionView/ViewController.swift
//
//  UIKit put a UICollectionView inside each UITableViewCell, bound each one
//  with `rx.items` and reset the binding in `prepareForReuse`. In SwiftUI a
//  horizontal ScrollView inside each row of a vertical one is all it takes,
//  and there is no cell reuse to manage.
//

import SwiftUI

private struct Shelf: Identifiable {
    let title: String
    let color: Color
    let apps: [String]
    var id: String { title }
}

private let shelves = [
    Shelf(title: "Games", color: .purple,
          apps: ["Puzzle Quest", "Space Race", "Word Hunt", "Tiny Farm", "Card Clash", "Sky Jump"]),
    Shelf(title: "Productivity", color: .blue,
          apps: ["Notes Pro", "Todo Today", "Calendar+", "Focus", "Scanner", "Mail Box"]),
    Shelf(title: "Photo & Video", color: .pink,
          apps: ["Filters", "Clip Cut", "Collage", "Retouch", "Slow Mo"]),
    Shelf(title: "Health", color: .green,
          apps: ["Step Count", "Sleep Well", "Water Log", "Yoga Daily", "Run Coach", "Calm"]),
    Shelf(title: "Travel", color: .orange,
          apps: ["Maps Go", "Trip Plan", "Phrasebook", "Currency", "Flight Track"]),
]

struct EmbeddedCollectionViewView: View {
    @State private var selectedApp: String?

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 24) {
                ForEach(shelves) { shelf in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(shelf.title)
                            .font(.title2.bold())
                            .padding(.horizontal)
                        ScrollView(.horizontal) {
                            LazyHStack(spacing: 16) {
                                ForEach(Array(shelf.apps.enumerated()), id: \.element) { index, app in
                                    Button {
                                        selectedApp = app
                                    } label: {
                                        VStack(spacing: 6) {
                                            RoundedRectangle(cornerRadius: 18)
                                                .fill(shelf.color.opacity(1 - Double(index) * 0.1))
                                                .frame(width: 84, height: 84)
                                            Text(app)
                                                .font(.footnote)
                                                .lineLimit(1)
                                                .frame(width: 84)
                                        }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal)
                        }
                        .scrollIndicators(.hidden)
                    }
                }
            }
            .padding(.vertical)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(selectedApp ?? "Apps").font(.headline)
            }
        }
    }
}

#Preview {
    NavigationStack { EmbeddedCollectionViewView() }
}
