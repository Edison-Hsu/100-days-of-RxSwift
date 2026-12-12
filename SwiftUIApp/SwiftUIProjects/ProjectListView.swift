//
//  ProjectListView.swift
//  SwiftUIProjects
//

import SwiftUI

struct ProjectInfo: Identifiable, Hashable {
    let number: Int
    let title: String
    var id: Int { number }
}

/// The 40 projects of the original "100 Days of Swift" list.
let allProjects: [ProjectInfo] = [
    "Tap Counter", "Tap or Hold Counter", "Swift iAd", "Tip Calculator",
    "Basic Table View", "Getting Current Date and Time", "Passing Data to Another View",
    "Swipe to Dismiss Keyboard", "Add Photo From Camera Roll", "Pull To Refresh Table View",
    "Deleting and Rearranging", "Add New Item", "Sticky Section Headers", "Jumpbar",
    "From Sketch to Xcode", "Building The User Interface", "The Model and Controllers",
    "Dynamic Data For Each Cell", "Buttons Above Keyboard", "Save Date, Location & Photo",
    "Set Location", "Setting The Date", "Change Date And Time", "Custom Collection View",
    "Scroll Views", "Action Sheet", "Search Bar in Table View", "Image Carousel",
    "Multiple Collection Views", "Segmented Control Views", "Custom Search Results",
    "Basic Animation", "Custom Swipe Transitions", "Spring Animations",
    "Core Animation & Masks 1", "Core Animation & Masks 2", "Custom Transitions",
    "Interactive Transitions", "Embedded Collection View", "Stretchy Header",
].enumerated().map { ProjectInfo(number: $0.offset + 1, title: $0.element) }

/// Returns the SwiftUI version of a project, or nil if it is not written yet.
@MainActor
func projectView(for project: ProjectInfo) -> AnyView? {
    switch project.number {
    case 1: AnyView(TapCounterView())
    case 2: AnyView(TapOrHoldCounterView())
    case 4: AnyView(TipCalculatorView())
    case 5: AnyView(BasicTableView())
    case 6: AnyView(CurrentDateTimeView())
    case 7: AnyView(PassingDataView())
    case 8: AnyView(SwipeToDismissKeyboardView())
    case 9: AnyView(AddPhotoFromCameraRollView())
    case 10: AnyView(PullToRefreshView())
    case 11: AnyView(DeletingAndRearrangingView())
    case 12: AnyView(AddNewItemView())
    case 13: AnyView(StickySectionHeadersView())
    case 14: AnyView(JumpbarView())
    case 16: AnyView(BuildingTheUserInterfaceView())
    case 17: AnyView(TheModelAndControllersView())
    case 18: AnyView(DynamicDataForEachCellView())
    case 19: AnyView(ButtonsAboveKeyboardView())
    case 20: AnyView(SaveDateLocationPhotoView())
    case 21: AnyView(SetLocationView())
    case 22: AnyView(SettingTheDateView())
    case 23: AnyView(ChangeDateAndTimeView())
    case 24: AnyView(CustomCollectionView())
    case 25: AnyView(ScrollViewsView())
    case 26: AnyView(ActionSheetView())
    case 27: AnyView(SearchBarInTableView())
    case 28: AnyView(ImageCarouselView())
    case 29: AnyView(MultipleCollectionViewsView())
    case 30: AnyView(SegmentedControlViewsView())
    case 31: AnyView(CustomSearchResultsView())
    case 32: AnyView(BasicAnimationView())
    case 33: AnyView(CustomSwipeTransitionsView())
    case 34: AnyView(SpringAnimationsView())
    case 35: AnyView(CoreAnimationAndMasks1View())
    case 36: AnyView(CoreAnimationAndMasks2View())
    case 37: AnyView(CustomTransitionsView())
    case 38: AnyView(InteractiveTransitionsView())
    case 39: AnyView(EmbeddedCollectionViewView())
    case 40: AnyView(StretchyHeaderView())
    default: nil
    }
}

struct ProjectListView: View {
    var body: some View {
        NavigationStack {
            List(allProjects) { project in
                if let view = projectView(for: project) {
                    NavigationLink {
                        view.navigationTitle(project.title)
                            .navigationBarTitleDisplayMode(.inline)
                    } label: {
                        ProjectRow(project: project, isDone: true)
                    }
                } else {
                    ProjectRow(project: project, isDone: false)
                }
            }
            .navigationTitle("40 iOS Projects")
        }
    }
}

private struct ProjectRow: View {
    let project: ProjectInfo
    let isDone: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text(project.number, format: .number.precision(.integerLength(2)))
                .font(.body.monospacedDigit().bold())
                .foregroundStyle(isDone ? AnyShapeStyle(.tint) : AnyShapeStyle(.tertiary))
            Text(project.title)
                .foregroundStyle(isDone ? .primary : .secondary)
            Spacer()
            if !isDone {
                Text("Coming soon")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
    }
}

#Preview {
    ProjectListView()
}
