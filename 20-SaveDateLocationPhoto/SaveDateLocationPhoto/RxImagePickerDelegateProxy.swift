//
//  RxImagePickerDelegateProxy.swift
//  RxExample
//
//  Created by Segii Shulga on 1/4/16.
//  Copyright © 2016 Krunoslav Zaher. All rights reserved.
//
import UIKit
import RxSwift
import RxCocoa

/// RxCocoa 4+ no longer ships an image picker delegate proxy, so one is defined here.
/// It must be registered once before use, see `AppDelegate`:
/// `RxImagePickerDelegateProxy.register { RxImagePickerDelegateProxy(imagePicker: $0) }`
open class RxImagePickerDelegateProxy
    : RxNavigationControllerDelegateProxy, UIImagePickerControllerDelegate {
    
    public init(imagePicker: UIImagePickerController) {
        super.init(navigationController: imagePicker)
    }
}
