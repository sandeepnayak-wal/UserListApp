//
//  NetworkManager.swift
//  UserListApp
//
//  Created by Sandeep on 29/11/25.
//

import Foundation

class NetworkManager {
    func fetchUsers(success: @escaping (UserDetailsModel) -> Void) {
        guard let url = URL(string: "https://dummyjson.com/users") else {
            return
        }
        URLSession.shared.dataTask(with: url) { data, error, _ in
            if let data = data {
                do {
                    let decoder = JSONDecoder()
                    let response = try decoder.decode(UserDetailsModel.self, from: data)
                    success(response)
                } catch {
                    print("Sandeep error: \(error)")
                }
            }
        }.resume()
    }
}
