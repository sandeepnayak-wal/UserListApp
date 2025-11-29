//
//  UserDetailsCell.swift
//  UserListApp
//
//  Created by Sandeep on 29/11/25.
//

import UIKit
import Kingfisher

class UserDetailsCell: UITableViewCell {
    
    static let identifier = "UserDetailsCell"
    
    let profileImageView : UIImageView = {
        let image = UIImageView()
        image.translatesAutoresizingMaskIntoConstraints = false
        image.layer.cornerRadius = 25
        image.clipsToBounds = true
        image.contentMode = .scaleAspectFit
        return image
    }()
    
    let firstNameLabel : UILabel = {
        let nameLabel = UILabel()
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.font = UIFont.boldSystemFont(ofSize: 16)
        return nameLabel
    }()
    
    let lastNameLabel : UILabel = {
        let nameLabel = UILabel()
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.font = UIFont.boldSystemFont(ofSize: 14)
        return nameLabel
    }()
    
    let nameStack : UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 5
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        contentView.addSubview(profileImageView)
        contentView.addSubview(firstNameLabel)
        contentView.addSubview(lastNameLabel)
        self.selectionStyle = .none
        self.selectionStyle = .none
        
        NSLayoutConstraint.activate([
            profileImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            profileImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            profileImageView.heightAnchor.constraint(equalToConstant: 50),
            profileImageView.widthAnchor.constraint(equalToConstant: 50),
            
            firstNameLabel.leadingAnchor.constraint(equalTo: profileImageView.trailingAnchor, constant: 10),
            firstNameLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            
            lastNameLabel.leadingAnchor.constraint(equalTo: firstNameLabel.trailingAnchor, constant: 5),
            lastNameLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            lastNameLabel.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -10)
        ])
    }
    
    func configure(with users: UserDetails) {
        firstNameLabel.text = users.firstName
        lastNameLabel.text = users.lastName
        
        if let url = URL(string: users.image) {
            profileImageView.kf.setImage(with: url)
        }
    }
}
