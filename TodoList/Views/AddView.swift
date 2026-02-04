//
//  AddView.swift
//  TodoList
//
//  Created by Louis Vincelli on 2/3/26.
//

import SwiftUI

struct AddView: View {
    // go back 1
    @Environment(\.dismiss) private var dismiss
    
    @Environment(ListViewModel.self) private var listViewModel
    
    @State var textFieldText: String = ""
    //@Environment(ListViewModel.self) private var listViewModel
    @State var alertTitle: String = ""
    @State var showAlert: Bool = false
    
    var body: some View {
        ScrollView {
            VStack {
                TextField("Type something here...", text: $textFieldText)
                    .padding(.horizontal)
                    .frame(height: 55)
                    //.background(Color(#colorLiteral(red: 0.921431005, green: 0.9214526415, blue: 0.9214410186, alpha: 1)))
                    .background(Color(UIColor.secondarySystemBackground))
                // or systemBackground
                    .cornerRadius(10)
                
                Button {
                    saveButtonPressed()
                } label: {
                    Text("Save".uppercased())
                        .foregroundStyle(Color.white)
                        .font(.headline)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(Color.accentColor)
                        .cornerRadius(10)
                }
            }
            .padding(14)
        }
        .navigationTitle("Add an Item 🖊️")
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Additional details if you want them.")
        }
    }
    
    func saveButtonPressed() {
        // if textIsAppropriate == true ...
        if textIsAppropriate() {
            listViewModel.addItem(title: textFieldText)
            dismiss()
        }
        //listViewModel.addItem(title: textFieldText)
        //dismiss()
    }
    
    func textIsAppropriate() -> Bool {
        if textFieldText.count < 3 {
            alertTitle = "Please enter a longer title"
            // showAlert.toggle()
            showAlert = true
            return false
        }
        return true
    }
    
//    func getAlert() {
//        return
//    }
}

#Preview {
    NavigationStack {
        AddView()
    }
    .environment(ListViewModel())
    //AddView()
//    Group {
//        NavigationStack {
//            AddView()
//        }
//        .preferredColorScheme(.light)
//        .environment(ListViewModel())
//        NavigationStack {
//            AddView()
//        }
//        .preferredColorScheme(.dark)
//        .environment(ListViewModel())
//    }
}
