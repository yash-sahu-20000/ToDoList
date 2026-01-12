//
//  ItemModel.swift
//  ToDoList
//
//  Created by Yash Sahu on 05/01/26.
//

import Foundation

struct ItemModel : Identifiable, Codable {
    let id : String
    var title: String
    var isCompleted: Bool
    
    init(id: String = UUID().uuidString ,title: String, isCompleted: Bool) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }
}
