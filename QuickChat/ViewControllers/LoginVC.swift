//
//  LoginVC.swift
//  QuickChat
//
//  Created by Abhay Rana on 28/10/25.
//

import UIKit
import FirebaseAuth

class LoginVC: UIViewController {

    //MARK: - IBOutlet
    @IBOutlet weak var mainShadowView: UIView!
    @IBOutlet weak var btnHidePassword: UIButton!
    @IBOutlet weak var btnCheckBox: UIButton!
    @IBOutlet weak var mainContentView: UIView!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    
    //MARK: - class lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        customizeUI()
        let string: String = "reverse"
        var reverse: String = ""
        
        for char in string {
            reverse = "\(char)\(reverse)"
        }
        print(reverse)
        
    }
    
    //MARK: - class methods
    func customizeUI() {
        self.mainContentView.layer.cornerRadius = 10
        if let email = DataManager.userLoginCredentials["email"] as? String,
           let password = DataManager.userLoginCredentials["password"] as? String {
            self.txtEmail.text = email
            self.txtPassword.text = password
            self.btnCheckBox.isSelected = true
        } else {
            self.btnCheckBox.isSelected = false
        }
    }
    
    func validation() -> String? {
        guard let email = self.txtEmail.text, !email.isEmpty else {
            return "Please enter email."
        }
        
        guard let password = self.txtPassword.text , !password.isEmpty else {
            return "Please enter password."
        }
        
        return ""
    }
    
    func goToHome() {
        print("Login Successfully.")
        if let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) {
            let storyboard = UIStoryboard(name: "Tabbar", bundle: nil)
            let rootVC = storyboard.instantiateViewController(withIdentifier: "TabbarVC")
            let navController = UINavigationController(rootViewController: rootVC)
            navController.isNavigationBarHidden = true
            window.rootViewController = navController
            window.makeKeyAndVisible()
        }
    }
 
    @IBAction func hidePasswordBtnAction(_ sender: UIButton) {
        self.btnHidePassword.isSelected = !self.btnHidePassword.isSelected
        self.txtPassword.isSecureTextEntry = !self.btnHidePassword.isSelected
    }
    
    @IBAction func remeberMeBtnAction(_ sender: UIButton) {
        btnCheckBox.isSelected.toggle()
        if btnCheckBox.isSelected {
            let credentials: [String: Any] = [
                "email": txtEmail.text ?? "",
                "password": txtPassword.text ?? ""
            ]
            DataManager.userLoginCredentials = credentials
        } else {
            DataManager.clearUserLoginCredentials()
        }
    }
    
    @IBAction func signupBtnAction(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Auth", bundle: nil)
        let vc = storyboard.instantiateViewController(identifier: "SignupVC")
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func loginBtnAction(_ sender: UIButton) {
        ActivityIndicator.shared.showActivityIndicator()
        guard let email = txtEmail.text,
              let password = txtPassword.text else { return }
        if let msg = self.validation() , msg != "" {
            Alerts.alert(message: msg)
            ActivityIndicator.shared.hideActivityIndicator()
            return
        } else {
            Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
                ActivityIndicator.shared.hideActivityIndicator()
                if let error = error {
                    print("Login error: \(error.localizedDescription)")
                    Alerts.alert(message: "Invalid credentials.")
                    return
                }
                let credentials: [String: Any] = [
                    "email": email,
                    "password": password
                ]
                DataManager.userLoginCredentials = credentials
                self?.goToHome()
            }
        }
    }
}
