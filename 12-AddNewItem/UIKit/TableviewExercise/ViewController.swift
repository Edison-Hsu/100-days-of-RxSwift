//
//  ViewController.swift
//  TableviewExercise
//
//  Created by 徐 栋栋 on 4/28/16.
//  Copyright © 2016 EdisonHsu. All rights reserved.
//

import UIKit
import RxSwift
import RxCocoa
import RxRelay

class ViewController: UIViewController, DataEnteredDelegate {
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var editButton: UIBarButtonItem!

    let disposeBag = DisposeBag()
    
    let items = BehaviorRelay(value: [
        "Mike",
        "Apples",
        "Ham",
        "Eggs"
        ])
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationItem.leftBarButtonItem = self.editButtonItem
        
        items.asObservable().bind(to: tableview.rx.items(cellIdentifier: "Cell", cellType: UITableViewCell.self), curriedArgument: { (row, element, cell) in
            cell.textLabel?.text = element
        }).disposed(by: disposeBag)
        
        tableview.rx.itemDeleted.subscribe(onNext: {
            [weak self] indexPath in
            guard let this = self else {
                return
            }
            var newItems = this.items.value
            newItems.remove(at: indexPath.row)
            this.items.accept(newItems)
        }).disposed(by: disposeBag)
        
        tableview.rx.itemMoved.subscribe(onNext: {
            [weak self] event in
            guard let this = self else {
                return
            }
            var newItems = this.items.value
            let ele = newItems.remove(at: event.sourceIndex.row)
            newItems.insert(ele, at: event.destinationIndex.row)
            this.items.accept(newItems)
        }).disposed(by: disposeBag)
        
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        tableview.isEditing = editing
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let secondViewController = segue.destination as! SecondViewController
        secondViewController.delegate = self
    }
    
    func userDidEnterInformation(_ info: String) {
        items.accept(items.value + [info])
    }

}

