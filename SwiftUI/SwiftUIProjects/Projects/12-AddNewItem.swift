//
//  12-AddNewItem.swift
//  UIKit + RxSwift version: 12-AddNewItem/TableviewExercise/ViewController.swift
//
//  UIKit used a delegate protocol to send the new item back from the second
//  screen. In SwiftUI the second screen gets a closure to call instead.
//

import SwiftUI

private struct GroceryItem: Identifiable {
    let id = UUID()
    var name: String
}

struct AddNewItemView: View {
    @State private var items = ["Milk", "Apples", "Ham", "Eggs"].map { GroceryItem(name: $0) }

    var body: some View {
        List {
            ForEach(items) { item in
                Text(item.name)
            }
            .onDelete { items.remove(atOffsets: $0) }
            .onMove { items.move(fromOffsets: $0, toOffset: $1) }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                EditButton()
            }
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    NewItemForm { name in
                        items.append(GroceryItem(name: name))
                    }
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

private struct NewItemForm: View {
    let onAdd: (String) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        Form {
            TextField("New item", text: $name)
                .focused($isFocused)
                .submitLabel(.done)
                .onSubmit(add)
        }
        .navigationTitle("Add Item")
        .onAppear { isFocused = true }
    }

    private func add() {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        onAdd(trimmed)
        dismiss()
    }
}

#Preview {
    NavigationStack { AddNewItemView() }
}
