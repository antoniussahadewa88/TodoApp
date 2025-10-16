//
//  AddTodoView.swift
//  TodoApp
//
//  Created by Perqara on 16/10/25.
//

import SwiftUI

struct AddTodoView: View {
    @ObservedObject var viewModel: TodoViewModel
    @Environment(\.dismiss) var dismiss
    @State private var title = ""

    var body: some View {
        NavigationView {
            Form {
                TextField("Todo title", text: $title)
            }
            .navigationTitle("Add Todo")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.addTodo(title: title)
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
