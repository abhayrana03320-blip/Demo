//
//  UserModel.swift
//  QuickChat
//
//  Created by Abhay Rana on 29/10/25.
//

import Foundation
import UIKit
import FirebaseCore

struct User {
    let uid: String
    let name: String
    let email: String
    let username: String
    let profileImageUrl: String
    var lastMessage: String?
    var birthday: String
    var lastMessageTimestamp: Timestamp?
}

