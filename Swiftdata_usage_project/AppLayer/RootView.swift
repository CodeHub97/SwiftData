//
//  RootView.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 22/04/26.
//

import Foundation
import SwiftUI
import SwiftData
struct RootView: View {
    @Environment(\.modelContext) private var context
    
    @StateObject private var router = AppRouter()
   
    var body: some View {
        let appContainer = AppDIContainer(context: context, router: router)
        
        NavigationStack(path: $router.path) {
            appContainer.makeUserListScreen()
            
                .navigationDestination(for: AppRoutes.self) { route in
                    switch route {
                    case .UserList:
                         appContainer.makeUserListScreen()
                    case .userDetails(id: let id):
                        appContainer.makeUserDetailScreen(userId: id)
                    case .editUser(id: let id):
                        appContainer.makeEditUserScreen(userId: id)
                    }
                }
            
               
        }
    }
}
