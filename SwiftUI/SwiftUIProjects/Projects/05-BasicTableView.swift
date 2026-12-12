//
//  05-BasicTableView.swift
//  UIKit version: 05-BasicTableView (storyboard only, no RxSwift)
//

import SwiftUI

struct BasicTableView: View {
    private let movies = ["Batman", "Iron Man", "Spiderman"]

    var body: some View {
        List(movies, id: \.self) { movie in
            Label(movie, systemImage: "film")
        }
    }
}

#Preview {
    NavigationStack { BasicTableView() }
}
