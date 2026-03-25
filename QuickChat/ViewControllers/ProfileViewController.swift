//
//  ProfileViewController.swift
//  QuickChat
//
//  Created by Abhay Rana on 09/11/25.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class ProfileViewController: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblBirthday: UILabel!
    @IBOutlet weak var lblUsername: UILabel!
    @IBOutlet weak var lblName: UILabel!
    
    //MARK: - Variables
    let db = Firestore.firestore()
    
    //MARK: - class lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.fetchCurrentUser()
    }
    
    //MARK: - class methods
    func fetchCurrentUser()  {
        guard let uid = Auth.auth().currentUser?.uid else {
            print("No current user logged in")
            return
        }
    
        ActivityIndicator.shared.showActivityIndicator()
    
        db.collection("users").document(uid).getDocument { snapshot, error in
            ActivityIndicator.shared.hideActivityIndicator()
    
            if let error = error {
                print("Error fetching current user: \(error.localizedDescription)")
                return
            }
    
            guard let data = snapshot?.data() else {
                print("No data for current user")
                return
            }
    
            // Map Firestore data into your User model
            let user = User(uid: uid, name: data["name"] as? String ?? "", email: data["email"] as? String ?? "", username: data["username"] as? String ?? "", profileImageUrl: "", birthday: data["birthday"] as? String ?? "")
            self.lblName.text = user.name
            self.lblEmail.text = user.email
            self.lblBirthday.text = user.birthday
            self.lblUsername.text = user.username
        }
    }
    
    
    @IBAction func logoutBtnAction(_ sender: UIButton) {
        DataManager.clearUserLoginCredentials()
        do {
               try Auth.auth().signOut()
               print("Signed out successfully!")
           } catch let error as NSError {
               print("Error signing out: %@", error)
           }
        if let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) {
            let storyboard = UIStoryboard(name: "Auth", bundle: nil)
            let vc = storyboard.instantiateViewController(identifier: "LoginVC")
            let navController = UINavigationController(rootViewController: vc)
            navController.isNavigationBarHidden = true
            window.rootViewController = navController
            window.makeKeyAndVisible()
        }
    }
}
