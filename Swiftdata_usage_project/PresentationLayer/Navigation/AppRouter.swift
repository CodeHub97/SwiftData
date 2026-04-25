//
//  AppRouter.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 23/04/26.
//

import Foundation
import Combine
import SwiftUI
final class AppRouter: ObservableObject {
    @Published var path = NavigationPath()
    
    func push(_ route: AppRoutes) {
        path.append(route)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
