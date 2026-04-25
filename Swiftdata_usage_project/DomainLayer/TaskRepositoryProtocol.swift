//
//  Task.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 23/04/26.
//

import Foundation

protocol TaskRepositoryProtocol {
   func add( _ userName: String)
   func delete(_ model: TaskModel)
   func edit(_ model: TaskModel, newName: String)
    
}
