//
//  ContentView.swift
//  TodoApp
//
//  Created by Perqara on 16/10/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TodoViewModel()
    @State private var isPresentingAddView = false

    var body: some View {
        NavigationView {
            VStack {
                AsyncImage(url: URL(string: "https://picsum.photos/300")) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }.frame(height: 150).clipped()
                
                HStack {
                    Text("My Todos test").font(.title2).bold()
                    Spacer()
                    Button(action: { isPresentingAddView = true }) {
                        Image(systemName: "plus").font(.title2)
                    }
                }.padding().background(Color(.systemBackground))
                
                List {
                    ForEach(viewModel.todos) { todo in
                        Text(todo.title)
                    }
                    .onDelete(perform: viewModel.deleteTodo)
                }
            }.navigationBarHidden(true)
        }.sheet(isPresented: $isPresentingAddView) {
            AddTodoView(viewModel: viewModel)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
