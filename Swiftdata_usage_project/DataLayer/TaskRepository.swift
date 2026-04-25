//
//  TaskRepository.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 22/04/26.
//

import Foundation
import SwiftData

final class TaskRepository: TaskRepositoryProtocol {
    private let context: ModelContext
    init(context: ModelContext) {
        self.context = context
    }
    func add(_ userName: String) {
        let task = TaskModel(id: Int.random(in: 1...100), name: userName)
        context.insert(task)
        
        saveChanges()
    }
    
    func edit(_ model: TaskModel, newName: String) {
        model.name = newName
        saveChanges()
    }
    
    func delete(_ model: TaskModel) {
        context.delete(model)
        
        saveChanges()
    }
    
    private func saveChanges() {
        do {
            try context.save()
        }catch let error {
            debugPrint(error)
        }
    }
}
