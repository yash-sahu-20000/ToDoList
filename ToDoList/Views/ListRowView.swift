//
//  ListRowView.swift
//  ToDoList
//
//  Created by Yash Sahu on 05/01/26.
//
import SwiftUI

struct ListRowView: View {
    let item : ItemModel
    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundColor(item.isCompleted ? .green : .red)
                .font(.title2)
            Text(item.title)
                .font(.body)
                .foregroundColor(.primary)
            Spacer()
        }
        .padding()
        .cornerRadius(8)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

#Preview {
    ContentView()
}
