//
//  29-MultipleCollectionViews.swift
//  UIKit + RxSwift version: 29-MultipleCollectionViews/MultipleCollectionViews/ViewController.swift
//
//  Two collection views on one screen: categories on top, the items of the
//  selected one below. UIKit bound each collection view to a BehaviorRelay of
//  the selected category. Here both read the same @State.
//

import SwiftUI

private struct Category: Identifiable {
    let name: String
    let color: Color
    let items: [String]
    var id: String { name }
}

private let categories = [
    Category(name: "Fruit", color: .red,
             items: ["Apple", "Banana", "Cherry", "Grape", "Lemon", "Mango", "Orange", "Peach", "Pear"]),
    Category(name: "Vegetables", color: .green,
             items: ["Bean", "Broccoli", "Cabbage", "Carrot", "Corn", "Onion", "Pea", "Potato"]),
    Category(name: "Bakery", color: .orange,
             items: ["Bagel", "Baguette", "Croissant", "Muffin", "Pretzel", "Rye", "Scone"]),
    Category(name: "Drinks", color: .blue,
             items: ["Coffee", "Juice", "Lemonade", "Milk", "Soda", "Tea", "Water"]),
    Category(name: "Dairy", color: .yellow,
             items: ["Butter", "Cheese", "Cream", "Yogurt"]),
]

struct MultipleCollectionViewsView: View {
    @State private var selected = categories[0]

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(.horizontal) {
                HStack(spacing: 8) {
                    ForEach(categories) { category in
                        let isSelected = category.id == selected.id
                        Button {
                            withAnimation { selected = category }
                        } label: {
                            Text(category.name)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(isSelected ? .white : category.color)
                                .frame(width: 110, height: 44)
                                .background(category.color.opacity(isSelected ? 1 : 0.15),
                                            in: RoundedRectangle(cornerRadius: 10))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }
            .scrollIndicators(.hidden)

            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(selected.items, id: \.self) { item in
                        Text(item)
                            .font(.subheadline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .aspectRatio(1, contentMode: .fit)
                            .background(selected.color.opacity(0.25), in: RoundedRectangle(cornerRadius: 10))
                    }
                }
                .padding(12)
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(selected.name).font(.headline)
            }
        }
    }
}

#Preview {
    NavigationStack { MultipleCollectionViewsView() }
}
