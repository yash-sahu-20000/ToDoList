//
//  AddView.swift
//  ToDoList
//
//  Created by Yash Sahu on 05/01/26.
//

import SwiftUI

struct AddView: View {
    @State var textFieldData : String = ""
    @EnvironmentObject var listViewModel : ListViewModel
    @Environment(\.presentationMode) var presentationMode
    
    @State var alertMessage: String = ""
    @State var showAlert : Bool = false
    
    var body: some View {
        
        
        ScrollView {
            VStack{
                TextField("Add Task...", text: $textFieldData)
                        .padding(.horizontal)
                        .frame(height: 55)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                    
                Button(action: onSaveButtonPressed)
                    {
                        HStack {
                                Image(systemName: "plus.app.fill")
                                Text("SAVE")
                                    .bold()
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .foregroundColor(.white)
                            .background(Color.accentColor)
                            .cornerRadius(15)
                    }
            }
            .padding()
            
        }
        .navigationTitle("Add task ✏️")
        .alert("Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }

        
    }
    
    func onSaveButtonPressed (){
        if isValidText(){
            listViewModel.addItem(task: textFieldData)
            presentationMode.wrappedValue.dismiss()
        }
        
    }
    
    func isValidText() -> Bool {
        if textFieldData.isEmpty {
            alertMessage = "Task cannot be empty"
            showAlert = true
            return false
        }

        if textFieldData.count < 5 {
            alertMessage = "Task must be at least 5 characters long"
            showAlert = true
            return false
        }

        return true
    }

}

#Preview {
    NavigationView {
        AddView()
    }
}
