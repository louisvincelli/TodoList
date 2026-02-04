//
//  ItemModel.swift
//  TodoList
//
//  Created by Louis Vincelli on 2/3/26.
//

// creating a datatype that has title as well as a boolean to see whether its completed or not for whether or not it is. to check if it is or not.

import Foundation

// write Model after to clarify it is the model in our app. Identifiable for ForEach loop just have to add id.
// IMMUTABLE STRUCT. all items are let not var which means never change. var can change from viewmodel but by accident can change which is bad in any view. Codable to transform to JSON. Decode and encode items, transform itemmodel intotdata and from dats.
struct ItemModel: Identifiable, Codable {
    //built in function that will create a random UUID and format/conform it to string. flexible for third party database if u need to put it there ro something like that
    //init initializer will ask for title and isCompleted or not
    //let id: String = UUID().uuidString
    let id: String
    let title: String
    let isCompleted: Bool
    
    // this is what its originally happening
//    init(title: String, isCompleted: Bool) {
//        self.id = UUID().uuidString
//        self.title = title
//        self.isCompleted = isCompleted
//    }
    // now we can initalize model with an id and then give it a string or without and then create one
    init(id: String = UUID().uuidString, title: String, isCompleted: Bool) {
        //self.id = UUID().uuidString
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }
    
    func updateCompletion() -> ItemModel {
        //creating new item model but want same id so do id
        return ItemModel(id: id, title: title, isCompleted: !isCompleted)
    }
}
// now if you do this and open parenthesis you have 2 initializers. one to add id directly and one to automatically create the id for us, no option to pick id
//ItemModel(
