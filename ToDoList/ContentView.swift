
//
//  ContentView.swift
//  ToDoList
//
//  Created by Yash Sahu on 04/01/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var listViewModel: ListViewModel = ListViewModel()

    var body: some View {
        NavigationView {
            ListView()
        }
        .environmentObject(listViewModel)
    }
}

#Preview {
    ContentView()
}
