//
//  DataModel.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 21/04/26.
//

import SwiftData
import Foundation

@Model
class TaskModel {
    var id: Int
    var name: String
    
    
    init(id: Int, name: String) {
        self.id = id
        self.name = name
    }
}
