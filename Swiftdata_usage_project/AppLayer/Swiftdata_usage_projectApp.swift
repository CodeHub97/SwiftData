//
//  Swiftdata_usage_projectApp.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 21/04/26.
//

import SwiftUI
import SwiftData




@main
struct Swiftdata_usage_projectApp: App {
   
    var body: some Scene {
        WindowGroup {
           RootView()
                

        }
        
        .modelContainer(for: [TaskModel.self])
       
    }
}
