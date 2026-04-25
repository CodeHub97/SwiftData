//
//  UserDetails.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 23/04/26.
//

import SwiftUI

struct UserDetails: View {
    @StateObject var viewModel: UserDetailViewModel
    let router: AppRouter
    var body: some View {
        VStack {
            Text("Profile details screen ")
            HStack {
                Button("BACK") {
                    
                    router.pop()
                  
                }.background(.red)
                    .cornerRadius(10)
                Button("  MOVE NEXT  ") {
                    
                    router.push(.editUser(id: viewModel.userId))
                  
                }.background(.red)
                    .cornerRadius(10)
            }
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            Text("\(viewModel.userId)")
        }
        
    }
}

//#Preview {
//    UserDetails(viewModel: UserDetailViewModel())
//}
