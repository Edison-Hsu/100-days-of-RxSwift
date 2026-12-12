//
//  11-DeletingAndRearranging.swift
//  UIKit + RxSwift version: 11-DeletingAndRearranging/TableviewExercise/ViewController.swift
//
//  RxSwift observed `itemDeleted` and `itemMoved` and rebuilt the array in a
//  BehaviorRelay. SwiftUI's `onDelete` and `onMove` edit the array directly.
//

import SwiftUI

struct DeletingAndRearrangingView: View {
    @State private var items = ["Milk", "Apples", "Ham", "Eggs"]

    var body: some View {
        List {
            ForEach(items, id: \.self) { item in
                Text(item)
            }
            .onDelete { items.remove(atOffsets: $0) }
            .onMove { items.move(fromOffsets: $0, toOffset: $1) }
        }
        .toolbar {
            EditButton()
        }
    }
}

#Preview {
    NavigationStack { DeletingAndRearrangingView() }
}
