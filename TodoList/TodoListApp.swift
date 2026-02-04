//
//  TodoListApp.swift
//  TodoList
//
//  Created by Louis Vincelli on 2/3/26.
//

import SwiftUI

/*
 MVVM Architecture
 Model - Data point
 View - UI
 ViewModel - observable obj or class that manages models/data for view
 */
// deleted content view from app default view that came w it when we created Views/ ListView.swift

@main
struct TodoListApp: App {
    
    //@State var listViewModel: ListViewModel = ListViewModel()
    @State private var listViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            //ContentView()
            //entire app will be in a navigation view/stack. all views in app now in nav stack.
            NavigationStack {
                ListView()

            }
            //.navigationViewStyle(StackNavigationViewStyle()) IS DEFAULT
            // can add navigationTitle("Title")
            // can add navigationBarTitleDisplayMode(.auotmatic) or .inline, .large
            .environment(listViewModel)
            //ListView()
            //.environment(listViewModel)
            
            // ANOTHER WAY TO DO THIS!!!!! :
//            NavigationStack {
//                ListView()
//                    .navigationTitle("Todo List")
//                    .navigationBarTitleDisplayMode(.large) // “style” the title
//                    .toolbar {
//                        ToolbarItem(placement: .topBarLeading) {
//                            Button("Edit") { /* ... */ }
//                        }
//                        ToolbarItem(placement: .topBarTrailing) {
//                            NavigationLink("Add") { AddView() }
//                        }
//                    }
//            }
//            .environment(listViewModel)
        }
    }
}

//FOR IPAD:
//NavigationSplitView {
//        SidebarView()
//    } content: {
//        ContentListView()
//    } detail: {
//        DetailView()
//    }

//import SwiftUI
//
//@main
//struct TodoListApp: App {
//    @State private var listViewModel = ListViewModel()
//
//    var body: some Scene {
//        WindowGroup {
//            RootContainerView()
//                .environment(listViewModel)
//        }
//    }
//}

//import SwiftUI
//
//struct RootContainerView: View {
//    @Environment(\.horizontalSizeClass) private var sizeClass
//
//    var body: some View {
//        if isPad {
//            // iPad: use a split view (or swap to NavigationStack if you prefer)
//            NavigationSplitView {
//                SidebarView()
//            } content: {
//                ContentListView()
//            } detail: {
//                DetailView()
//            }
//        } else {
//            // iPhone: use a single NavigationStack
//            NavigationStack {
//                ListView()
//                    .navigationTitle("Todo List")
//                    .navigationBarTitleDisplayMode(.large)
//            }
//        }
//    }
//
//    private var isPad: Bool {
//        UIDevice.current.userInterfaceIdiom == .pad
//    }
//}

//struct SidebarView: View {
//    var body: some View {
//        List {
//            NavigationLink("All Items", destination: ContentListView())
//        }
//        .navigationTitle("Sidebar")
//    }
//}
//
//struct ContentListView: View {
//    var body: some View {
//        List {
//            NavigationLink("Example Item", destination: DetailView())
//        }
//        .navigationTitle("Items")
//    }
//}
//
//struct DetailView: View {
//    var body: some View {
//        Text("Detail")
//            .navigationTitle("Detail")
//    }
//}

//if sizeClass == .regular {
//    // iPad-like width (or iPhone Plus in landscape)
//    NavigationSplitView { ... }
//} else {
//    NavigationStack { ... }
//}
