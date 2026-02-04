//
//  NoItemsView.swift
//  TodoList
//
//  Created by Louis Vincelli on 2/3/26.
//

import SwiftUI

struct NoItemsView: View {
    
    @State var animate: Bool = false
    let secondaryAccentColor = Color("SecondaryAccentColor")
    
    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                Text("There are no items!")
                    .font(.title)
                    .fontWeight(.semibold)
                Text("Are you a productive person? I think you should click the add button and add a bunch of items to your todo list!")
                    .padding(.bottom, 20)
                // navigation within our nav view/stack push to nav view so add nav link
                NavigationLink(destination: AddView(), label: {
                    Text("Add Something 🥳")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        //.background(Color.accentColor)
                        .background(animate ? secondaryAccentColor : Color.accentColor)
                        .cornerRadius(10)
                })
                .padding(.horizontal, animate ? 30 : 50)
                .shadow(
                    color: animate ? secondaryAccentColor.opacity(0.7) : Color.accentColor.opacity(0.7),
                    radius: animate ? 30 : 10,
                    x: 0, y: animate ? 50 : 30
                )
                .scaleEffect(animate ? 1.1 : 1.0)
                // moving up and down :
                .offset(y: animate ? -7 : 0)
            }
            // PORTRAIT MODE MAXWIDTH IS 350 OR SO
            .frame(maxWidth: 400)
            .multilineTextAlignment(.center)
            .padding(40)
            .onAppear(perform: {
                addAnimation()
            })
//            .onAppear {
//                
//            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    //underneath body func
    func addAnimation() {
        // if already animated once when we opened app dont animate again if we hit add then back.
        guard !animate else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(
                //.easeInOut
                Animation
                    .easeInOut(duration: 2.0)
                    .repeatForever()
            ) {
                animate.toggle()
            }
        }
    }
}

#Preview {
    // added this to see random title and because navStack is in root app file
    NavigationStack {
        NoItemsView()
            .navigationTitle("Title")
    }
   // NoItemsView()
}
