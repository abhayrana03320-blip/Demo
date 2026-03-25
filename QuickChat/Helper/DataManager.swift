//
//  DataManager.swift
//  QuickChat
//
//  Created by Abhay Rana on 01/11/25.
//

import Foundation
 
class DataManager {
    
    static var remeberMe: String? {
        set {
            UserDefaults.standard.set(newValue, forKey: "remeberMe")
        }
        get {
            return UserDefaults.standard.string(forKey: "remeberMe")
        }
    }
    
    static var userLoginCredentials: [String: Any] {
        set {
            UserDefaults.standard.set(newValue, forKey: "userLoginCredentials")
            UserDefaults.standard.synchronize()
        }
        get {
            return UserDefaults.standard.dictionary(forKey: "userLoginCredentials") ?? [:]
        }
    }
    
    static func clearUserLoginCredentials() {
        UserDefaults.standard.removeObject(forKey: "userLoginCredentials")
        UserDefaults.standard.synchronize()
    }
}
