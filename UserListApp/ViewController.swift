//
//  ViewController.swift
//  UserListApp
//
//  Created by Sandeep on 29/11/25.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var userDetailsTableView: UITableView!
    private var users : [UserDetails] = []
    var viewodel = NetworkManager()
   
    override func viewDidLoad() {
        super.viewDidLoad()
        userDetailsTableView.dataSource = self
        userDetailsTableView.delegate = self
        userDetailsTableView.separatorStyle = .none
        
        userDetailsTableView.rowHeight = 80
        loadUsers()
        // Do any additional setup after loading the view.
       // userDetailsTableView.register(UserDetailsCell.self, forCellReuseIdentifier: UserDetailsCell.identifier)
    }
    
    func loadUsers() {
        viewodel.fetchUsers { response in
            self.users = response.users
            DispatchQueue.main.async {
                self.userDetailsTableView.reloadData()
            }
        }
    }
}

extension ViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: UserDetailsCell.identifier, for: indexPath) as! UserDetailsCell
        let users = users[indexPath.row]
        cell.configure(with: users)
        return cell
    }
}

