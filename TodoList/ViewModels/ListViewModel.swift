//
//  ListViewModel.swift
//  TodoList
//
//  Created by Louis Vincelli on 2/3/26.
//

import Foundation
//import Observation
// importing so delete and moveitem works
import SwiftUI
import Observation

// ALL FUNCTIONS IN HERE ARE CRUD FUNCTIONS CREATE READ UPDATE DELETE. anytime youre dealing w data all functions are gonna derive and be derivatives of all 4 crud functions. CREATE ALL 4 TYPES OF FUNCTIONS WITH DATA EVERYTIME YOU CREATE DATA!!!!!
/*
 CRUD FUNCTIONS
 Create
 Read
 Update
 Delete
 */
// save them to user defaults everytime we edit. and when we open our app we are fetching the same data from user defaults and putting it in our app.

//final means it cant be subclased.
// NO APP STORAGE BECAUSE WE ARE IN CLASS, NOT VIEW DIRECTLY. SO USE USER DEFAULTS INSTEAD
@Observable
final class ListViewModel {
    var items: [ItemModel] = [] {
        // everytime we set items array, this function will get called if we change array
        didSet {
            // save them to user defaults everytime we edit. and when we open our app we are fetching the same data from user defaults and putting it in our app.
            saveItems()
        }
    }
    let itemsKey: String = "items_list"

    init() { getItems() }

    func getItems() {
//        items.append(contentsOf: [
//            ItemModel(title: "This is the first title!", isCompleted: false),
//            ItemModel(title: "This is the second", isCompleted: true),
//            ItemModel(title: "Third", isCompleted: false),
//        ])
        
        // since optional i wanna make sure we do have item models or data so use GUARD
        //guard let data = UserDefaults.standard.data(forKey: itemsKey) else { return }
        //guard let savedItems = try? JSONDecoder().decode([ItemModel].self, from: data) else { return }
        
        // COMBINE THEM
        guard
            let data = UserDefaults.standard.data(forKey: itemsKey),
            let savedItems = try? JSONDecoder().decode([ItemModel].self, from: data)
        else { return }
        
        // if we get both not optional anymore
        self.items = savedItems
    }
    
    func deleteItem(indexSet: IndexSet) {
        items.remove(atOffsets: indexSet)
    }
    
    func moveItem(from: IndexSet, to: Int) {
        items.move(fromOffsets: from, toOffset: to)
    }
    
    func addItem(title: String) {
        let newItem = ItemModel(title: title, isCompleted: false)
        items.append(newItem)
    }
    
    func updateItem(item: ItemModel) {
        // get index first where its at
        //if let index = items.firstIndex { existingItem in
            //return existingItem.id == item.id
            // if not item w same id will return nil so safely unwrap
        //}
        // SAME AS THIS BUT BETTER
        if let index = items.firstIndex(where: {$0.id == item.id}) {
            // technically creating new item model so fix initializer in ItemModel.
            // DO NOT UPDATE ITEMS OUTSIDE OF ITEM MODEL ONLY WITHIN ITEM MODEL
            //items[index] = ItemModel(title: item.title, isCompleted: !item.isCompleted)
            items[index] = item.updateCompletion()
        }
    }
    
    func saveItems() {
        //none values are ItemModel and we cant save directly into userdefault.
        // CONVERT TO JSON DATA.
        //UserDefaults.standard.set
        // if this is successful we would have created  ajson encoder which can convert things into json data and then convert items into json data. putting necoded data intouserdefaults
        if let encodedData = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encodedData, forKey: itemsKey)
        }
    }
}

//class ListViewModel {
//    // cant use @State in regular class only in View
//    @Published var items: [ItemModel] = []
//    
//    //customize init function when we call class already being done anyways. inited. it will immediately get items, which gets 3 fake models and append them to items array.
//    init() {
//        getItems()
//    }
//    
//    func getItems() {
//        let newItems = [
//            ItemModel(title: "This is the first title!", isCompleted: false),
//            ItemModel(title: "This is the second", isCompleted: true),
//            ItemModel(title: "Third", isCompleted: false),
//        ]
//        //multiple items appending then do contentsOf: newItems
//        items.append(contentsOf: newItems)
//    }
//}

////Using final on a class signals that the class is not intended to be subclassed. In Swift, that has a few practical benefits for a view model like ListViewModel:
//• Performance: The compiler can devirtualize method calls on a final class, because it knows there can’t be overrides. That can make calls slightly faster and reduce vtable lookups.
//• Safety/Intent: It communicates design intent clearly: “Don’t subclass this.” For many view models, composition is preferred over inheritance, and you don’t want consumers to override behavior.
//• Simpler evolution: If you later refactor internal methods or properties, you don’t have to worry about breaking subclasses or overridden behavior.

// When not to use final:
//• If you explicitly want to allow subclassing (e.g., a base view model with specialized subclasses), then omit final.
//• If you’re writing a framework API where extensibility via subclassing is a supported customization point, keep it open (or mark specific methods open/public appropriately).
// For most app-level MVVM view models, marking them final is a sensible default: they’re concrete types, not intended as base classes, and benefit from the small performance and clarity wins.
