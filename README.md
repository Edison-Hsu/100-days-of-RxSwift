# 40 iOS Projects: UIKit + RxSwift vs SwiftUI
The 40 projects of [samvlu's 100 Days of Swift](https://samvlu.com/index.html), written twice so the two approaches can be compared side by side:

- **UIKit + RxSwift**: the numbered folders (`01-TapCounter`, `02-TapOrHoldCounter`, ...), one Xcode project each. Originally written in 2016 and since upgraded to RxSwift 6 and Swift 5.
- **SwiftUI**: one app in [`SwiftUI/`](SwiftUI) that lists all 40 projects and opens a screen for each one done so far. Open `SwiftUI/SwiftUIProjects.xcodeproj` (Xcode 16 or later, iOS 17+, Swift 6, no dependencies). Each file in `SwiftUI/SwiftUIProjects/Projects` names the UIKit file it corresponds to.

| Version | Done |
|---|---|
| UIKit + RxSwift | 1–40 (except 3, the iAd framework no longer exists) |
| SwiftUI | 1, 2, 4–14, 16–40 |

**UIKit + RxSwift toolchain** (after the RxSwift 6 migration)
- Swift 5
- Xcode 15 or later
- iOS 12.0+ (projects 23 and later: iOS 13.0+, built in code without storyboards)
- RxSwift / RxCocoa / RxRelay 6.9, RxDataSources 5.0
- CocoaPods. Dependencies are no longer committed, so run `pod install` in a project folder and then open its `.xcworkspace`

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
![gif](gifs/22-SettingTheDate.gif)

What I Learned:

- How to format date from DatePicker

## PROJECT 21 - Set Location
##### 2016-10-17 
![gif](gifs/21-SetLocation.gif)

What I Learned:

- Get current location with RxSwift

## PROJECT 20 - Save Date Location Photo
##### 2016-10-13
![gif](gifs/20-SaveDateLocationPhoto.gif)

What I Learned:

- UITableView simple data source with RxSwift
- Get current location with RxSwift
- Get image with RxSwift

Tools: Xcode

## PROJECT 19 - BUTTONS ABOVE KEYBOARD
##### 2016-05-14
![gif](gifs/19-ButtonsAboveKeyboard.gif)

What I Learned:

- Create an Accessory Input View
- Use icons for UIButtons

Tools: Sketch, Xcode, Vim

## PROJECT 18 - DYNAMIC DATA FOR EACH CELL
##### 2016-05-13
![gif](gifs/18-DynamicDataForEachCell.gif)

##### Part 4 of Contacts App for iOS

What I Learned:

- Load data with RxSwift
- Push ViewController with rx_selected
- How to show multiline in UILable

Tools: Sketch, Xcode, Vim

## PROJECT 17 - THE MODEL AND CONTROLLERS
##### 2016-05-13
![gif](gifs/17-TheModelAndControllers.png)

##### Part 3 of Contacts App for iOS

What I Learned:

- Store and access data in Json File
- Create Section Headers and Rows in Tables

Tools: Sketch, Xcode, Vim

## PROJECT 16 - BUILDING THE USER INTERFACE
##### 2016-05-08
![gif](gifs/16-BuildingTheUserInterface.png)

##### Part 2 of Contacts App for iOS

What I Learned:

- Use Navigation, Table View and View Controllers
- Use Auto Layout for creating Universal Apps

Tools: Sketch, Xcode, Vim

## PROJECT 15 - FROM SKETCH TO XCODE
##### 2016-05-07
![gif](gifs/15-FromSketchToXcode.png)

##### Part 1 of Contacts App for iOS

What I Learned:

- How to use Sketch

Tools: Sketch, Xcode, Vim

Sketch is a very awesome design tool. I just use few time to finish the task and it's very easy to export assets.

## PROJECT 14 - JUMPBAR
##### 2016-05-07
![gif](gifs/14-Jumpbar.gif)

What I Learned:

- How to config dataSource in RxSwift
- Learn Create an Indexed Table View 

## PROJECT 13 - STICKY SECTION HEADERS
##### 2016-05-02
![gif](gifs/13-StickySectionHeaders.gif)

What I Learned:

- How to build sticky section tableview
- How to use RxTableViewSectionedReloadDataSource in RxSwift


## PROJECT 12 - ADD NEW ITEM
##### 2016-04-30
![gif](gifs/12-AddNewItem.gif)

What I Learned:

- How to show keyboard when view appear
- How to pass data back to view controller


## PROJECT 11 - DELETING AND REARRANGING
##### 2016-04-28
![gif](gifs/11-DeletingAndRearranging.gif)

What I Learned:

- How to use rx_itemMoved in RxSwift
- How to use rx_itemDeleted in RxSwift
- Learn what is editButtonItem in UITableView

## PROJECT 10 - PULL TO REFRESH TABLE VIEW
##### 2016-04-16
![gif](gifs/10-PullToRefreshTableView.gif)

What I Learned:

- How to use TableView binding in RxSwift
- Learn what is Variable in RxSwift
- Hot to refresh data in RxSwift

## PROJECT 9 - ADD PHOTO FROM CAMERA ROLL
##### 2016-04-16

![gif](gifs/9-AddPhotoFromCameraRoll.gif)

What I Learned:

- How to use UIImagePickerController in RxSwift
- Control how the image is displayed to prevent stretching

## PROJECT 8 - SWIPE DOWN TO DISMISS KEYBOARD
##### 2016-04-11

![gif](gifs/8-SwipeDownToDismissKeyboard.gif)

What I Learned:

- How to use UISwipeGestureRecognizer in RxSwift
- Auto-launch the Keyboard when the View loads

## PROJECT 7 - PASSING DATA TO ANOTHER VIEW
##### 2016-04-09

![gif](gifs/7-PassingDataToAnotherView.gif)

What I Learned:

- How to send data through segue

## PROJECT 6 - GETTING CURRENT DATE AND TIME
##### 2016-04-08

![gif](gifs/6-GettingCurrentDateAndTime.gif)

What I Learned:

- How to work with RxSwift#BindTo
- Hot to use NSDateFormatter with build in dateStyle and timeStyle


## PROJECT 5 - BASIC TABLE VIEW
##### 2016-04-06

![gif](gifs/5-BasicTableView.png)

What I Learned:

- Build Custom Table View Controller
- Work with Nav Bar Buttons
- Populate Table Rows with local data

## PROJECT 4 - Tip Calculator
##### 2016-04-03

![gif](gifs/4-tip-calculator.gif)

What I Learned:

- How to use UISlider in RxSwift
- Create a toolbar above the keyboard

## PROJECT 2 - Tap Or Hold Counter
##### 2016-03-30

![gif](gifs/2-tap-or-hold-counter.gif)

What I Learned:

- Hot to use UILongGestureRecognizer in RxSwift



## PROJECT 1 - Tap Counter
##### 2016-03-27

![gif](gifs/1-tap-counter.gif)

What I Learned:

- Hot to use UIButton#rx_tap
- How to use RxSwift#DisposeBag
- Custom Navigation item


[![Star History Chart](https://api.star-history.com/svg?repos=Edison-Hsu/100-days-of-RxSwift&type=Date)](https://star-history.com/#Edison-Hsu/100-days-of-RxSwift&Date)
