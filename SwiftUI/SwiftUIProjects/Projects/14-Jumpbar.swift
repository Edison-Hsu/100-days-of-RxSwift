//
//  14-Jumpbar.swift
//  UIKit + RxSwift version: 14-Jumpbar/TableviewExercise/ViewController.swift
//
//  UITableView has a built-in section index ("jump bar"). SwiftUI's List has
//  none on iOS 17, so this builds one: tap or drag along the letters and a
//  ScrollViewReader scrolls to that section.
//

import SwiftUI

struct JumpbarView: View {
    var body: some View {
        ScrollViewReader { proxy in
            List {
                ForEach(sampleNameSections) { section in
                    Section(section.letter) {
                        ForEach(section.names.indices, id: \.self) { index in
                            Text(section.names[index])
                                // The first row of each section is the scroll target.
                                .id(index == 0 ? section.letter : "\(section.letter)-\(index)")
                        }
                    }
                }
            }
            .listStyle(.plain)
            .overlay(alignment: .trailing) {
                SectionIndexBar(letters: sampleNameSections.map(\.letter)) { letter in
                    proxy.scrollTo(letter, anchor: .top)
                }
            }
        }
    }
}

private struct SectionIndexBar: View {
    let letters: [String]
    let onSelect: (String) -> Void

    @State private var height: CGFloat = 0
    @State private var selectedIndex: Int?

    var body: some View {
        VStack(spacing: 4) {
            ForEach(letters, id: \.self) { letter in
                Text(letter)
                    .font(.caption.bold())
                    .foregroundStyle(.tint)
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 6)
        .contentShape(Rectangle())
        .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { height = $0 }
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { select(at: $0.location.y) }
                .onEnded { _ in selectedIndex = nil }
        )
    }

    private func select(at y: CGFloat) {
        guard height > 0, !letters.isEmpty else { return }
        let index = min(max(Int(y / height * CGFloat(letters.count)), 0), letters.count - 1)
        guard index != selectedIndex else { return }
        selectedIndex = index
        onSelect(letters[index])
    }
}

#Preview {
    NavigationStack { JumpbarView() }
}
