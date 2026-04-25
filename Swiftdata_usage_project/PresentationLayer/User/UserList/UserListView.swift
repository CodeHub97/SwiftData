//
//  ContentView.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 21/04/26.
//

import SwiftUI
import SwiftData

struct UserListView: View {
    
    @StateObject var viewModel: UserListViewModel
    let router: AppRouter
    @Query private var list: [TaskModel]
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            
            HStack {
                Spacer()
                Button("  Add new User  ") {
                    
                 
                    viewModel.addUser("Gagan")
                  
                }.background(.red)
                    .cornerRadius(10)
                
                
               
                
              
            }.background(.gray)
            
            List {
                ForEach(list.indices, id: \.self) { index in
                    HStack {
                        Text("\(index)")
                            .padding(.trailing, 20)
                        Text("\(list[index].name) \(list[index].id)")
                    }
                    .contentShape(Rectangle()) // Makes the whole row tappable
                    .onTapGesture {
                        router.push(.userDetails(id: list[index].id))
                        
                    }
                }
                .onDelete(perform: deleteUser) // Correctly attached to ForEach
            }
        }
        .padding()
    }
    
    func deleteUser(at offset: IndexSet) {
        offset.map{ list[$0]}.forEach{ task in
            viewModel.deleteUser(task)
        }
       
    }
}

//#Preview {
//    
//  
//    UserListView(viewModel: UserListViewModel(.))
//}
