//
//  25-ScrollViews.swift
//  UIKit + RxSwift version: 25-ScrollViews/ScrollViews/ViewController.swift
//
//  UIKit used a paging UIScrollView with a stack of pages, mapped
//  `rx.contentOffset` to a page number for the UIPageControl, and scrolled
//  back when the page control was tapped. A ScrollView with paging and
//  `scrollPosition(id:)` keeps the page number in @State both ways.
//

import SwiftUI

private struct Page: Identifiable {
    let title: String
    let symbol: String
    let color: Color
    var id: String { title }
}

private let pages = [
    Page(title: "Chats", symbol: "message.fill", color: .blue),
    Page(title: "Camera", symbol: "camera.fill", color: .yellow),
    Page(title: "Stories", symbol: "person.2.fill", color: .purple),
]

struct ScrollViewsView: View {
    @State private var currentPage: String? = pages[0].id

    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 0) {
                ForEach(pages) { page in
                    page.color
                        .overlay {
                            Image(systemName: page.symbol)
                                .font(.system(size: 96))
                                .foregroundStyle(.white)
                        }
                        .containerRelativeFrame([.horizontal, .vertical])
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollIndicators(.hidden)
        .scrollPosition(id: $currentPage)
        .overlay(alignment: .bottom) {
            PageDots(count: pages.count, current: pages.firstIndex(where: { $0.id == currentPage }) ?? 0) { index in
                withAnimation { currentPage = pages[index].id }
            }
            .padding(.bottom, 16)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(currentPage ?? "").font(.headline)
            }
        }
    }
}

private struct PageDots: View {
    let count: Int
    let current: Int
    let onSelect: (Int) -> Void

    var body: some View {
        HStack(spacing: 10) {
            ForEach(0..<count, id: \.self) { index in
                Circle()
                    .fill(index == current ? Color.primary : Color.secondary.opacity(0.5))
                    .frame(width: 8, height: 8)
                    .onTapGesture { onSelect(index) }
            }
        }
        .padding(8)
        .background(.ultraThinMaterial, in: Capsule())
    }
}

#Preview {
    NavigationStack { ScrollViewsView() }
}
