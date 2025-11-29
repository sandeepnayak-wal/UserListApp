//
//  UserDetailsModel.swift
//  UserListApp
//
//  Created by Sandeep on 29/11/25.
//

import Foundation

struct UserDetailsModel: Codable {
    let users: [UserDetails]
}

struct UserDetails: Codable {
    let id: Int
    let firstName: String
    let lastName: String
    let image: String
}

