//
//  24-CustomCollectionView.swift
//  UIKit + RxSwift version: 24-CustomCollectionView/CustomCollectionView/ViewController.swift
//
//  UIKit needed a UICollectionViewCell subclass, a flow layout sized in
//  `viewDidLayoutSubviews` and `rx.items` / `rx.modelSelected`. LazyVGrid with
//  two flexible columns does the layout, and each card is a Button.
//

import SwiftUI

private struct Destination: Identifiable {
    let name: String
    let symbol: String
    let color: Color
    var id: String { name }
}

private let destinations = [
    Destination(name: "Beach", symbol: "sun.max.fill", color: .orange),
    Destination(name: "Mountains", symbol: "triangle.fill", color: .green),
    Destination(name: "City", symbol: "building.2.fill", color: .indigo),
    Destination(name: "Lake", symbol: "drop.fill", color: .blue),
    Destination(name: "Desert", symbol: "flame.fill", color: .red),
    Destination(name: "Forest", symbol: "leaf.fill", color: .teal),
    Destination(name: "Snow", symbol: "snow", color: .gray),
    Destination(name: "Island", symbol: "cloud.sun.fill", color: .pink),
    Destination(name: "Night Sky", symbol: "moon.stars.fill", color: .purple),
    Destination(name: "Countryside", symbol: "house.fill", color: .yellow),
]

struct CustomCollectionView: View {
    @State private var selected: String?

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(destinations) { destination in
                    Button {
                        selected = destination.name
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: destination.symbol)
                                .font(.system(size: 36))
                            Text(destination.name)
                                .font(.headline)
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .aspectRatio(4 / 3, contentMode: .fit)
                        .background(destination.color, in: RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(12)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(selected ?? "Pick a destination").font(.headline)
            }
        }
    }
}

#Preview {
    NavigationStack { CustomCollectionView() }
}
