//
//  40-StretchyHeader.swift
//  UIKit + RxSwift version: 40-StretchyHeader/StretchyHeader/ViewController.swift
//
//  UIKit put the header inside the table's content inset and recomputed its
//  frame from `tableView.rx.contentOffset`. In SwiftUI the header reads its
//  own position with a GeometryReader: when pulled down (minY > 0) it grows
//  upwards by that amount; when scrolled up it moves at half speed.
//

import SwiftUI

struct StretchyHeaderView: View {
    private let headerHeight: CGFloat = 300

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                GeometryReader { geometry in
                    let minY = geometry.frame(in: .scrollView).minY
                    let isPulled = minY > 0
                    LinearGradient(colors: [.indigo, .pink, .orange],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                        .overlay {
                            Image(systemName: "mountain.2.fill")
                                .font(.system(size: 100))
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        .frame(height: isPulled ? headerHeight + minY : headerHeight)
                        .clipped()
                        // Pulled: pin to the top. Scrolled up: parallax.
                        .offset(y: isPulled ? -minY : -minY / 2)
                }
                .frame(height: headerHeight)
                .zIndex(-1)

                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(1...30, id: \.self) { row in
                        Text("Row \(row)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color(.systemBackground))
                        Divider().padding(.leading)
                    }
                }
                .background(Color(.systemBackground))
            }
        }
        .ignoresSafeArea(edges: .top)
    }
}

#Preview {
    NavigationStack { StretchyHeaderView() }
}
