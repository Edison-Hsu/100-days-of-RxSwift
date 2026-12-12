//
//  13-StickySectionHeaders.swift
//  UIKit + RxSwift version: 13-StickySectionHeaders/TableviewExercise/ViewController.swift
//
//  UIKit needed RxDataSources for the sections plus a delegate for the header
//  views. A plain-style SwiftUI List with Sections pins the headers by itself.
//

import SwiftUI

struct StickySectionHeadersView: View {
    var body: some View {
        List {
            ForEach(sampleNameSections) { section in
                Section(section.letter) {
                    // Some names repeat, so rows are identified by position.
                    ForEach(section.names.indices, id: \.self) { index in
                        Text(section.names[index])
                    }
                }
            }
        }
        .listStyle(.plain)
    }
}

#Preview {
    NavigationStack { StickySectionHeadersView() }
}
