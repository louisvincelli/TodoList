//
//  ListRowView.swift
//  TodoList
//
//  Created by Louis Vincelli on 2/3/26.
//

import SwiftUI

struct ListRowView: View {
    
    //let title: String
    let item: ItemModel
    
    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundStyle(item.isCompleted ? .green : .gray)
            //Text(title)
            Text(item.title)
            Spacer()
        }
        .font(.title2)
        .padding(.vertical, 8)
    }
}

#Preview {
    var item1 = ItemModel(title: "First item!", isCompleted: false)
    var item2 = ItemModel(title: "Second item!", isCompleted: true)
    //ListRowView(title: "This is the first title")
//    ListRowView(item: ItemModel(title: "Preview item", isCompleted: false))
    //ListRowView(item: ItemModel(id: "preview-id", title: "Preview item", isCompleted: true))
    Group {
        ListRowView(item: item1)
        ListRowView(item: item2)
    }
    //ListRowView(item: .preview)
}
//.previewLayout(.sizeThatFits)

extension ItemModel {
    static let preview = ItemModel(title: "Preview item", isCompleted: false)
}

extension ItemModel {
    static let sampleIncomplete = ItemModel(title: "Buy milk", isCompleted: false)
    static let sampleComplete = ItemModel(title: "Walk dog", isCompleted: true)
}
