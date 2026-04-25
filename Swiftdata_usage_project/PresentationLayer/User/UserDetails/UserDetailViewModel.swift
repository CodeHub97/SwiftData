//
//  UserDetailViewModel.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 23/04/26.
//

import Foundation
import Combine
final class UserDetailViewModel: ObservableObject {
    let userId: Int
    
    init(userId: Int) {
        self.userId = userId
    }
    
    
}
