//
//  AppDIContainer.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 22/04/26.
//

import Foundation
import SwiftUI
import SwiftData

class AppDIContainer {
    private var context: ModelContext
    private var router: AppRouter
    init(context: ModelContext, router: AppRouter) {
        self.context = context
        self.router = router
    }
    
    func makeUserListScreen() -> some View {
        let userTask = TaskRepository(context: context)
        let viewModel = UserListViewModel(userTask)
       return UserListView(viewModel: viewModel, router: router)
    }
    
    
    func makeUserDetailScreen(userId: Int) -> some View {
     let viewModel = UserDetailViewModel(userId: userId)
        return UserDetails(viewModel: viewModel, router: router)
    }
    
    func makeEditUserScreen(userId: Int) -> some View {
        let viewModel = EditUserViewModel()
        return EditUser(viewModel: viewModel, router: router)
    }
}
