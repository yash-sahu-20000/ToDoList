//
//  ListViewModel.swift
//  ToDoList
//
//  Created by Yash Sahu on 05/01/26.
//

import Foundation
import Combine
import SwiftUI

class ListViewModel: ObservableObject{
    
    @Published var items: [ItemModel] = []{
        didSet{
            saveItems()
        }
    }
    
    let itemKey : String = "ITEM_KEY"
    
    init(){
        getItems()
    }
    
    func getItems(){
        guard
            let data = UserDefaults.standard.data(forKey: itemKey),
            let decodedData = try? JSONDecoder().decode([ItemModel].self, from: data)
        else {
            return
        }
        self.items = decodedData
    }
    
    func deleteItem(Id: IndexSet){
        items.remove(atOffsets: Id)
    }
    
    func moveItem(from: IndexSet, to: Int) {
        items.move(fromOffsets: from, toOffset: to)
    }
    
    func addItem(task: String){
        items.append(ItemModel(title: task, isCompleted: false))
    }
    
    func updateItem(item: ItemModel) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = ItemModel(id: item.id,title: item.title,isCompleted: !item.isCompleted)
        }
    }
    
    func saveItems(){
        if let encodedData = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encodedData, forKey: itemKey)
        }
    }

}
