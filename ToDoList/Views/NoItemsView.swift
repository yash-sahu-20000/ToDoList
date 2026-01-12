//
//  NoItemsView.swift
//  ToDoList
//
//  Created by Yash Sahu on 10/01/26.
//

import SwiftUI

struct NoItemsView: View {

    @State var animate: Bool = false
    
    var secAccentColor = Color("SecAccentColor")
    var priAccentColor = Color("AccentColor")

    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                Text("No Items")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.gray)

                Text("Do you want to add something?")
                    .foregroundColor(.gray)

                NavigationLink {
                    AddView()
                } label: {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text("Add Something")
                            .bold()
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .foregroundColor(.white)
                    .background(animate ? priAccentColor : secAccentColor )
                    .cornerRadius(15)
                    .padding(.horizontal)
                    .scaleEffect(animate ? 1.15 : 1.0)
                    .shadow(color: .gray, radius: 10)
                }
                .padding(20)
                .onAppear {
                    addAnimation()
                }

            }
            .padding(40)
            .frame(maxWidth: 400)
        }

    }

    func addAnimation() {
        guard !animate else { return }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            withAnimation(
                Animation
                    .easeInOut(duration: 1.5)
                    .repeatForever()
            ) {
                animate = true
            }
        }
    }
}


#Preview {
    NavigationView {
        NoItemsView()
        .navigationTitle("naviagtion title")
    }
    
}
