//
//  ListView.swift
//  TodoList
//
//  Created by Louis Vincelli on 2/3/26.
//

import SwiftUI

struct ListView: View {
    
//    @State var items: [String] = ["This is the first title!", "This is the second!", "Third!"]
    //if itemmodel doesnt show up do product  clean build folder or SHIFT + COMMAND + K
//    @State var items: [ItemModel] = [
//        ItemModel(title: "This is the first title!", isCompleted: false),
//        ItemModel(title: "This is the second", isCompleted: true),
//        ItemModel(title: "Third", isCompleted: false),
//    ]
    //@State private var viewModel = ListViewModel()
    @Environment(ListViewModel.self) private var listViewModel
    
    var body: some View {
        ZStack {
            if listViewModel.items.isEmpty {
                //Text("No items to show")
                    //.foregroundColor(.secondary)
                NoItemsView()
                // everytime it popsup on screen when you delete last todo list it gently comes back up.
                    .transition(AnyTransition.opacity.animation(.easeIn))
            } else {
                List {
                    //ListRowView(title: "This is the first title!")
                    //conform to hashable. or dont need initializer since conforming from other file. we conformed to identifiable in our model and each item has an id so get rid of id: \.self just loop on items
        //            ForEach(items, id: \.self) { item in
        //                ListRowView(title: item)
        //            }
                    ForEach(listViewModel.items) { item in
                        ListRowView(item: item)
                            .onTapGesture {
                                withAnimation(.linear) {
                                    listViewModel.updateItem(item: item)
                                }
                            }
                        //Text(item.title)
                        //Text("Hi")
                        //ListRowView(title: item)
                    }
                    .onDelete(perform: listViewModel.deleteItem)
                    .onMove(perform: listViewModel.moveItem)
                    // onDelete(perform: indexSet in items.remove atOffsets: indexSet
                    // onDelete(perform: deleteItem)
                    //.onMove( {indices, newOffset
                    //.onMode(perform: moveItem)
                }
                //.listStyle(.plain)
            }
        }
        //.listStyle(.plain)
        // REGARDLESS WHETHER SHOWS TEXT OR LIST SHOW NAV TITLE AND TOOLBAR ON SCREEN ALWAYS.
        .navigationTitle("Todo List 📝")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Edit") { /* ... */ }
            }
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink("Add", destination: //Text("Destination")
                               AddView()
                )
//                Button {
//                    // action
//                } label: {
//                    Image(systemName: "plus")
//                }
            }
        }
        
        // USEW VIEWMODEL INSTEAD
//        func deleteItem(indexSet: IndexSet) {
//            items.remove(atOffsets: indexSet)
//        }
        // fun moveItem(from: IndexSet, to: Int) {
        // items.move(fromOffsets: from, toOffset: to)
        // }
    }
}
//we know its in a navstack so might as well do it in the preview too
#Preview {
    NavigationStack {
        ListView()
    }
    // need to add to preview. actual app works but preview need to be added
    .environment(ListViewModel())
   // ListView()
}

//extract subview
//struct listrowview() : View {}

