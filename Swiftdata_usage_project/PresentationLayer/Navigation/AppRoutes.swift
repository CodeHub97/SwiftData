//
//  AppRoutes.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 23/04/26.
//

import Foundation

enum AppRoutes: Hashable {
   case UserList
   case userDetails(id: Int)
    case editUser(id: Int)
    
    var title: String {
        switch self {
        case .UserList: return "User list"
        case .userDetails(id: let id):
            return "User Detail"
        case .editUser(id: let id):
            return "Edit user"
        }
    }
}
