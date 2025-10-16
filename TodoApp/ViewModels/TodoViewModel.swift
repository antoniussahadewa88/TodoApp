//
//  TodoViewModel.swift
//  TodoApp
//
//  Created by Perqara on 16/10/25.
//

import Foundation
import SwiftUI
import Combine

class TodoViewModel : ObservableObject {
    
    @Published var todos: [TodoItem] = []
    
    func addTodo(title: String) {
        let newTodo = TodoItem(title:title)
        todos.append(newTodo)
    }
    
    func deleteTodo(atOffsets offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
    }
}
