//
//  UserListViewModel.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 22/04/26.
//

import Foundation
import Combine


final class UserListViewModel: ObservableObject {

    private let userTask: TaskRepositoryProtocol
    
    init(_ task: TaskRepositoryProtocol) {
        self.userTask = task
    }
   
    
    func addUser( _ name: String) {
        self.userTask.add(name)
    }
    
    func deleteUser( _ model: TaskModel) {
        self.userTask.delete(model)
    }
    
    
}
