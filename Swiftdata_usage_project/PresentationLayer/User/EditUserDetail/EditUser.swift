//
//  EditUser.swift
//  Swiftdata_usage_project
//
//  Created by Gaganpreet Singh on 23/04/26.
//

import SwiftUI

struct EditUser: View {
    @StateObject  var viewModel: EditUserViewModel
    let router: AppRouter
    var body: some View {
        VStack {
            Text("Edit profile")
                 
                 HStack {
                Button("BACK") {
                    
                    router.pop()
                    
                }.background(.red)
                    .cornerRadius(10)
                Button("  BACK TO ROOT  ") {
                    
                    router.popToRoot()
                    
                }.background(.red)
                    .cornerRadius(10)
            }
        }
    }
}

//#Preview {
//    EditUser(viewModel: EditUserViewModel())
//}
