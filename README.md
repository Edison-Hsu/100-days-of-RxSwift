# 40 iOS Projects: UIKit + RxSwift vs SwiftUI
The 40 projects of [samvlu's 100 Days of Swift](https://samvlu.com/index.html), written twice so the two approaches can be compared side by side.

Each project has one folder holding both versions:

```
01-TapCounter/
├── UIKit/                  UIKit + RxSwift: Podfile, Xcode project and workspace, sources
├── SwiftUI/TapCounter.swift
└── demo.gif
...
SwiftUIApp/                 the SwiftUI app that hosts every SwiftUI/ screen, plus Shared/ code
```

- **UIKit + RxSwift**: one Xcode project per day in `NN-Name/UIKit`. Originally written in 2016 and since upgraded to RxSwift 6 and Swift 5.
- **SwiftUI**: each day's screen is `NN-Name/SwiftUI/Name.swift`, and its header names the UIKit file it corresponds to. They all build into one app: open `SwiftUIApp/SwiftUIProjects.xcodeproj` (Xcode 16 or later, iOS 17+, Swift 6, no dependencies), which lists all 40 projects.

| # | Project | UIKit + RxSwift | SwiftUI | Demo |
|---|---|---|---|---|
| 01 | [Tap Counter](01-TapCounter) | [UIKit](01-TapCounter/UIKit) | [SwiftUI](01-TapCounter/SwiftUI/TapCounter.swift) | [demo](01-TapCounter/demo.gif) |
| 02 | [Tap Or Hold Counter](02-TapOrHoldCounter) | [UIKit](02-TapOrHoldCounter/UIKit) | [SwiftUI](02-TapOrHoldCounter/SwiftUI/TapOrHoldCounter.swift) | [demo](02-TapOrHoldCounter/demo.gif) |
| 04 | [Tip Calculator](04-TipCalculator) | [UIKit](04-TipCalculator/UIKit) | [SwiftUI](04-TipCalculator/SwiftUI/TipCalculator.swift) | [demo](04-TipCalculator/demo.gif) |
| 05 | [Basic Table View](05-BasicTableView) | [UIKit](05-BasicTableView/UIKit) | [SwiftUI](05-BasicTableView/SwiftUI/BasicTableView.swift) | [demo](05-BasicTableView/demo.png) |
| 06 | [Getting Current Date And Time](06-GettingCurrentDateAndTime) | [UIKit](06-GettingCurrentDateAndTime/UIKit) | [SwiftUI](06-GettingCurrentDateAndTime/SwiftUI/GettingCurrentDateAndTime.swift) | [demo](06-GettingCurrentDateAndTime/demo.gif) |
| 07 | [Passing Data To Another View](07-PassingDataToAnotherView) | [UIKit](07-PassingDataToAnotherView/UIKit) | [SwiftUI](07-PassingDataToAnotherView/SwiftUI/PassingDataToAnotherView.swift) | [demo](07-PassingDataToAnotherView/demo.gif) |
| 08 | [Swipe To Dismiss Keyboard](08-SwipeToDismissKeyboard) | [UIKit](08-SwipeToDismissKeyboard/UIKit) | [SwiftUI](08-SwipeToDismissKeyboard/SwiftUI/SwipeToDismissKeyboard.swift) | [demo](08-SwipeToDismissKeyboard/demo.gif) |
| 09 | [Add Photo From Camera Roll](09-AddPhotoFromCameraRoll) | [UIKit](09-AddPhotoFromCameraRoll/UIKit) | [SwiftUI](09-AddPhotoFromCameraRoll/SwiftUI/AddPhotoFromCameraRoll.swift) | [demo](09-AddPhotoFromCameraRoll/demo.gif) |
| 10 | [Pull To Refresh Table View](10-PullToRefreshTableView) | [UIKit](10-PullToRefreshTableView/UIKit) | [SwiftUI](10-PullToRefreshTableView/SwiftUI/PullToRefreshTableView.swift) | [demo](10-PullToRefreshTableView/demo.gif) |
| 11 | [Deleting And Rearranging](11-DeletingAndRearranging) | [UIKit](11-DeletingAndRearranging/UIKit) | [SwiftUI](11-DeletingAndRearranging/SwiftUI/DeletingAndRearranging.swift) | [demo](11-DeletingAndRearranging/demo.gif) |
| 12 | [Add New Item](12-AddNewItem) | [UIKit](12-AddNewItem/UIKit) | [SwiftUI](12-AddNewItem/SwiftUI/AddNewItem.swift) | [demo](12-AddNewItem/demo.gif) |
| 13 | [Sticky Section Headers](13-StickySectionHeaders) | [UIKit](13-StickySectionHeaders/UIKit) | [SwiftUI](13-StickySectionHeaders/SwiftUI/StickySectionHeaders.swift) | [demo](13-StickySectionHeaders/demo.gif) |
| 14 | [Jumpbar](14-Jumpbar) | [UIKit](14-Jumpbar/UIKit) | [SwiftUI](14-Jumpbar/SwiftUI/Jumpbar.swift) | [demo](14-Jumpbar/demo.gif) |
| 15 | [From Sketch To Xcode](15-FromSketchToXcode) | design only | – | [demo](15-FromSketchToXcode/demo.png) |
| 16 | [Building The User Interface](16-BuildingTheUserInterface) | [UIKit](16-BuildingTheUserInterface/UIKit) | [SwiftUI](16-BuildingTheUserInterface/SwiftUI/BuildingTheUserInterface.swift) | [demo](16-BuildingTheUserInterface/demo.png) |
| 17 | [The Model And Controllers](17-TheModelAndControllers) | [UIKit](17-TheModelAndControllers/UIKit) | [SwiftUI](17-TheModelAndControllers/SwiftUI/TheModelAndControllers.swift) | [demo](17-TheModelAndControllers/demo.png) |
| 18 | [Dynamic Data For Each Cell](18-DynamicDataForEachCell) | [UIKit](18-DynamicDataForEachCell/UIKit) | [SwiftUI](18-DynamicDataForEachCell/SwiftUI/DynamicDataForEachCell.swift) | [demo](18-DynamicDataForEachCell/demo.gif) |
| 19 | [Buttons Above Keyboard](19-ButtonsAboveKeyboard) | [UIKit](19-ButtonsAboveKeyboard/UIKit) | [SwiftUI](19-ButtonsAboveKeyboard/SwiftUI/ButtonsAboveKeyboard.swift) | [demo](19-ButtonsAboveKeyboard/demo.gif) |
| 20 | [Save Date Location Photo](20-SaveDateLocationPhoto) | [UIKit](20-SaveDateLocationPhoto/UIKit) | [SwiftUI](20-SaveDateLocationPhoto/SwiftUI/SaveDateLocationPhoto.swift) | [demo](20-SaveDateLocationPhoto/demo.gif) |
| 21 | [Set Location](21-SetLocation) | [UIKit](21-SetLocation/UIKit) | [SwiftUI](21-SetLocation/SwiftUI/SetLocation.swift) | [demo](21-SetLocation/demo.gif) |
| 22 | [Setting The Date](22-SettingTheDate) | [UIKit](22-SettingTheDate/UIKit) | [SwiftUI](22-SettingTheDate/SwiftUI/SettingTheDate.swift) | [demo](22-SettingTheDate/demo.gif) |
| 23 | [Change Date And Time](23-ChangeDateAndTime) | [UIKit](23-ChangeDateAndTime/UIKit) | [SwiftUI](23-ChangeDateAndTime/SwiftUI/ChangeDateAndTime.swift) |  |
| 24 | [Custom Collection View](24-CustomCollectionView) | [UIKit](24-CustomCollectionView/UIKit) | [SwiftUI](24-CustomCollectionView/SwiftUI/CustomCollectionView.swift) |  |
| 25 | [Scroll Views](25-ScrollViews) | [UIKit](25-ScrollViews/UIKit) | [SwiftUI](25-ScrollViews/SwiftUI/ScrollViews.swift) |  |
| 26 | [Action Sheet](26-ActionSheet) | [UIKit](26-ActionSheet/UIKit) | [SwiftUI](26-ActionSheet/SwiftUI/ActionSheet.swift) |  |
| 27 | [Search Bar In Table View](27-SearchBarInTableView) | [UIKit](27-SearchBarInTableView/UIKit) | [SwiftUI](27-SearchBarInTableView/SwiftUI/SearchBarInTableView.swift) |  |
| 28 | [Image Carousel](28-ImageCarousel) | [UIKit](28-ImageCarousel/UIKit) | [SwiftUI](28-ImageCarousel/SwiftUI/ImageCarousel.swift) |  |
| 29 | [Multiple Collection Views](29-MultipleCollectionViews) | [UIKit](29-MultipleCollectionViews/UIKit) | [SwiftUI](29-MultipleCollectionViews/SwiftUI/MultipleCollectionViews.swift) |  |
| 30 | [Segmented Control Views](30-SegmentedControlViews) | [UIKit](30-SegmentedControlViews/UIKit) | [SwiftUI](30-SegmentedControlViews/SwiftUI/SegmentedControlViews.swift) |  |
| 31 | [Custom Search Results](31-CustomSearchResults) | [UIKit](31-CustomSearchResults/UIKit) | [SwiftUI](31-CustomSearchResults/SwiftUI/CustomSearchResults.swift) |  |
| 32 | [Basic Animation](32-BasicAnimation) | [UIKit](32-BasicAnimation/UIKit) | [SwiftUI](32-BasicAnimation/SwiftUI/BasicAnimation.swift) |  |
| 33 | [Custom Swipe Transitions](33-CustomSwipeTransitions) | [UIKit](33-CustomSwipeTransitions/UIKit) | [SwiftUI](33-CustomSwipeTransitions/SwiftUI/CustomSwipeTransitions.swift) |  |
| 34 | [Spring Animations](34-SpringAnimations) | [UIKit](34-SpringAnimations/UIKit) | [SwiftUI](34-SpringAnimations/SwiftUI/SpringAnimations.swift) |  |
| 35 | [Core Animation And Masks 1](35-CoreAnimationAndMasks1) | [UIKit](35-CoreAnimationAndMasks1/UIKit) | [SwiftUI](35-CoreAnimationAndMasks1/SwiftUI/CoreAnimationAndMasks1.swift) |  |
| 36 | [Core Animation And Masks 2](36-CoreAnimationAndMasks2) | [UIKit](36-CoreAnimationAndMasks2/UIKit) | [SwiftUI](36-CoreAnimationAndMasks2/SwiftUI/CoreAnimationAndMasks2.swift) |  |
| 37 | [Custom Transitions](37-CustomTransitions) | [UIKit](37-CustomTransitions/UIKit) | [SwiftUI](37-CustomTransitions/SwiftUI/CustomTransitions.swift) |  |
| 38 | [Interactive Transitions](38-InteractiveTransitions) | [UIKit](38-InteractiveTransitions/UIKit) | [SwiftUI](38-InteractiveTransitions/SwiftUI/InteractiveTransitions.swift) |  |
| 39 | [Embedded Collection View](39-EmbeddedCollectionView) | [UIKit](39-EmbeddedCollectionView/UIKit) | [SwiftUI](39-EmbeddedCollectionView/SwiftUI/EmbeddedCollectionView.swift) |  |
| 40 | [Stretchy Header](40-StretchyHeader) | [UIKit](40-StretchyHeader/UIKit) | [SwiftUI](40-StretchyHeader/SwiftUI/StretchyHeader.swift) |  |

Project 03 used the iAd framework, which no longer exists, so it was removed.

**UIKit + RxSwift toolchain** (after the RxSwift 6 migration)
- Swift 5
- Xcode 15 or later
- iOS 12.0+ (projects 23 and later: iOS 13.0+, built in code without storyboards)
- RxSwift / RxCocoa / RxRelay 6.9, RxDataSources 5.0
- CocoaPods. Dependencies are no longer committed, so run `pod install` in a project's `UIKit` folder and then open its `.xcworkspace`

Notable migration changes from RxSwift 3:
- `addDisposableTo(_:)` → `disposed(by:)`, `bindNext` → `bind(onNext:)`
- `Variable` → `BehaviorRelay` (RxRelay)
- `UIBindingObserver` → `Binder`
- `RxDataSources` data sources are now created with `configureCell` in the initializer
- Custom delegate proxies (`CLLocationManager`, `UIImagePickerController`) use the generic `DelegateProxy<P, D>` and are registered; `RxImagePickerDelegateProxy` is registered in `AppDelegate`

Original toolchains:

**Project 1-19**
- Apple Swift version 2.2 (swiftlang-703.0.18.1 clang-703.0.29)
- Xcode 7.3
- iOS 9.3
- Simulator iPhone 6s 
- RxSwift 2.5

**Project 20-40**
- Apple Swift version 3.0 (swiftlang-800.0.46.2 clang-800.0.38)
- Xcode Version 8.0 (8A218a)
- iOS 10.0
- Simulator iPhone 7
- RxSwift 3.0

## PROJECT 40 - STRETCHY HEADER
##### Added 2026-12

- Resize a header from `tableView.rx.contentOffset`
- SwiftUI: a `GeometryReader` reading its own `minY` in the scroll view

## PROJECT 39 - EMBEDDED COLLECTION VIEW
##### Added 2026-12

- A collection view in each table cell, rebound per cell with a fresh `DisposeBag` in `prepareForReuse`
- SwiftUI: horizontal `ScrollView`s inside a vertical one

## PROJECT 38 - INTERACTIVE TRANSITIONS
##### Added 2026-12

- Drive `UIPercentDrivenInteractiveTransition` from `UIPanGestureRecognizer.rx.event`
- SwiftUI: an offset that follows a `DragGesture`, with `predictedEndTranslation` for flicks

## PROJECT 37 - CUSTOM TRANSITIONS
##### Added 2026-12

- Circular reveal with a transitioning delegate and an animated `CAShapeLayer` mask
- SwiftUI: an overlay masked by a growing `Circle`

## PROJECT 36 - CORE ANIMATION & MASKS 2
##### Added 2026-12

- Shimmering text: `CAGradientLayer` masked by `CATextLayer`
- Bind a slider to `CAShapeLayer.strokeEnd` with a custom `Binder`
- SwiftUI: `.mask { Text }` and `Circle().trim`

## PROJECT 35 - CORE ANIMATION & MASKS 1
##### Added 2026-12

- Reveal through a star `CAShapeLayer` mask animated with `CABasicAnimation`
- SwiftUI: a custom `Shape` as `.mask` with `scaleEffect`

## PROJECT 34 - SPRING ANIMATIONS
##### Added 2026-12

- `UIView.animate(usingSpringWithDamping:)` with sliders combined through `withLatestFrom`
- SwiftUI: `.interpolatingSpring(duration:bounce:initialVelocity:)`

## PROJECT 33 - CUSTOM SWIPE TRANSITIONS
##### Added 2026-12

- Push and pop from `UISwipeGestureRecognizer.rx.event` with a custom navigation animator
- SwiftUI: asymmetric `.transition`s driven by a `DragGesture`

## PROJECT 32 - BASIC ANIMATION
##### Added 2026-12

- Merge button taps into one stream of animations for `UIView.animate`
- SwiftUI: `withAnimation`, including its completion

## PROJECT 31 - CUSTOM SEARCH RESULTS
##### Added 2026-12

- A results controller for `UISearchController`, fed by `debounce` + `flatMapLatest`
- SwiftUI: `.task(id:)` cancels the previous search

## PROJECT 30 - SEGMENTED CONTROL VIEWS
##### Added 2026-12

- Switch child view controllers with `UISegmentedControl.rx.selectedSegmentIndex`
- SwiftUI: a segmented `Picker` bound to an enum

## PROJECT 29 - MULTIPLE COLLECTION VIEWS
##### Added 2026-12

- Two collection views, each bound to the same `BehaviorRelay` with `rx.items`
- SwiftUI: a horizontal `ScrollView` and a `LazyVGrid` reading one `@State`

## PROJECT 28 - IMAGE CAROUSEL
##### Added 2026-12

- Snap to a card with a `UICollectionViewFlowLayout` subclass
- Follow the centered card with `rx.contentOffset`
- SwiftUI: `scrollTargetBehavior(.viewAligned)` and `scrollPosition(id:)`

## PROJECT 27 - SEARCH BAR IN TABLE VIEW
##### Added 2026-12

- `UISearchController` with `searchBar.rx.text`, `debounce` and `distinctUntilChanged`
- SwiftUI: `.searchable` and a computed filter

## PROJECT 26 - ACTION SHEET
##### Added 2026-12

- Wrap `UIAlertController` in `Observable.create` and chain it with `flatMapFirst`
- SwiftUI: `confirmationDialog`

## PROJECT 25 - SCROLL VIEWS
##### Added 2026-12

- Paging `UIScrollView` with a page control driven by `rx.contentOffset`
- SwiftUI: `scrollTargetBehavior(.paging)` and `containerRelativeFrame`

## PROJECT 24 - CUSTOM COLLECTION VIEW
##### Added 2026-12

- Custom `UICollectionViewCell` bound with `rx.items(cellIdentifier:cellType:)`
- `rx.modelSelected`
- SwiftUI: `LazyVGrid`

## PROJECT 23 - CHANGE DATE AND TIME
##### Added 2026-12

- Push a picker screen and follow its `rx.date` with `flatMapLatest`
- SwiftUI: pass a `Binding` to the picker screen

## PROJECT 22 - SETTING THE DATE
##### 2016-11-11
![gif](22-SettingTheDate/demo.gif)

What I Learned:

- How to format date from DatePicker

## PROJECT 21 - Set Location
##### 2016-10-17 
![gif](21-SetLocation/demo.gif)

What I Learned:

- Get current location with RxSwift

## PROJECT 20 - Save Date Location Photo
##### 2016-10-13
![gif](20-SaveDateLocationPhoto/demo.gif)

What I Learned:

- UITableView simple data source with RxSwift
- Get current location with RxSwift
- Get image with RxSwift

Tools: Xcode

## PROJECT 19 - BUTTONS ABOVE KEYBOARD
##### 2016-05-14
![gif](19-ButtonsAboveKeyboard/demo.gif)

What I Learned:

- Create an Accessory Input View
- Use icons for UIButtons

Tools: Sketch, Xcode, Vim

## PROJECT 18 - DYNAMIC DATA FOR EACH CELL
##### 2016-05-13
![gif](18-DynamicDataForEachCell/demo.gif)

##### Part 4 of Contacts App for iOS

What I Learned:

- Load data with RxSwift
- Push ViewController with rx_selected
- How to show multiline in UILable

Tools: Sketch, Xcode, Vim

## PROJECT 17 - THE MODEL AND CONTROLLERS
##### 2016-05-13
![gif](17-TheModelAndControllers/demo.png)

##### Part 3 of Contacts App for iOS

What I Learned:

- Store and access data in Json File
- Create Section Headers and Rows in Tables

Tools: Sketch, Xcode, Vim

## PROJECT 16 - BUILDING THE USER INTERFACE
##### 2016-05-08
![gif](16-BuildingTheUserInterface/demo.png)

##### Part 2 of Contacts App for iOS

What I Learned:

- Use Navigation, Table View and View Controllers
- Use Auto Layout for creating Universal Apps

Tools: Sketch, Xcode, Vim

## PROJECT 15 - FROM SKETCH TO XCODE
##### 2016-05-07
![gif](15-FromSketchToXcode/demo.png)

##### Part 1 of Contacts App for iOS

What I Learned:

- How to use Sketch

Tools: Sketch, Xcode, Vim

Sketch is a very awesome design tool. I just use few time to finish the task and it's very easy to export assets.

## PROJECT 14 - JUMPBAR
##### 2016-05-07
![gif](14-Jumpbar/demo.gif)

What I Learned:

- How to config dataSource in RxSwift
- Learn Create an Indexed Table View 

## PROJECT 13 - STICKY SECTION HEADERS
##### 2016-05-02
![gif](13-StickySectionHeaders/demo.gif)

What I Learned:

- How to build sticky section tableview
- How to use RxTableViewSectionedReloadDataSource in RxSwift


## PROJECT 12 - ADD NEW ITEM
##### 2016-04-30
![gif](12-AddNewItem/demo.gif)

What I Learned:

- How to show keyboard when view appear
- How to pass data back to view controller


## PROJECT 11 - DELETING AND REARRANGING
##### 2016-04-28
![gif](11-DeletingAndRearranging/demo.gif)

What I Learned:

- How to use rx_itemMoved in RxSwift
- How to use rx_itemDeleted in RxSwift
- Learn what is editButtonItem in UITableView

## PROJECT 10 - PULL TO REFRESH TABLE VIEW
##### 2016-04-16
![gif](10-PullToRefreshTableView/demo.gif)

What I Learned:

- How to use TableView binding in RxSwift
- Learn what is Variable in RxSwift
- Hot to refresh data in RxSwift

## PROJECT 9 - ADD PHOTO FROM CAMERA ROLL
##### 2016-04-16

![gif](09-AddPhotoFromCameraRoll/demo.gif)

What I Learned:

- How to use UIImagePickerController in RxSwift
- Control how the image is displayed to prevent stretching

## PROJECT 8 - SWIPE DOWN TO DISMISS KEYBOARD
##### 2016-04-11

![gif](08-SwipeToDismissKeyboard/demo.gif)

What I Learned:

- How to use UISwipeGestureRecognizer in RxSwift
- Auto-launch the Keyboard when the View loads

## PROJECT 7 - PASSING DATA TO ANOTHER VIEW
##### 2016-04-09

![gif](07-PassingDataToAnotherView/demo.gif)

What I Learned:

- How to send data through segue

## PROJECT 6 - GETTING CURRENT DATE AND TIME
##### 2016-04-08

![gif](06-GettingCurrentDateAndTime/demo.gif)

What I Learned:

- How to work with RxSwift#BindTo
- Hot to use NSDateFormatter with build in dateStyle and timeStyle


## PROJECT 5 - BASIC TABLE VIEW
##### 2016-04-06

![gif](05-BasicTableView/demo.png)

What I Learned:

- Build Custom Table View Controller
- Work with Nav Bar Buttons
- Populate Table Rows with local data

## PROJECT 4 - Tip Calculator
##### 2016-04-03

![gif](04-TipCalculator/demo.gif)

What I Learned:

- How to use UISlider in RxSwift
- Create a toolbar above the keyboard

## PROJECT 2 - Tap Or Hold Counter
##### 2016-03-30

![gif](02-TapOrHoldCounter/demo.gif)

What I Learned:

- Hot to use UILongGestureRecognizer in RxSwift



## PROJECT 1 - Tap Counter
##### 2016-03-27

![gif](01-TapCounter/demo.gif)

What I Learned:

- Hot to use UIButton#rx_tap
- How to use RxSwift#DisposeBag
- Custom Navigation item


[![Star History Chart](https://api.star-history.com/svg?repos=Edison-Hsu/100-days-of-RxSwift&type=Date)](https://star-history.com/#Edison-Hsu/100-days-of-RxSwift&Date)
