//
//  SignupVC.swift
//  QuickChat
//
//  Created by Abhay Rana on 28/10/25.
//

import UIKit
import Firebase
import FirebaseAuth
import FirebaseFirestore
import FirebaseStorage
import TOCropViewController

class SignupVC: BaseVC {
    
    //MARK: - IBOutlets
    @IBOutlet weak var txtConfirmPassword: UITextField!
    @IBOutlet weak var btnPasswordHide: UIButton!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var btnConfirmPassHide: UIButton!
    @IBOutlet weak var btnUploadImage: UIButton!
    @IBOutlet weak var txtUsername: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtBirthday: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtName: UITextField!
    
    //MARK: - Variables
    let db = Firestore.firestore()
    
    //MARK: - class lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.txtBirthday.delegate = self
    }
    
    //MARK: - class methods
    func validation() -> String? {
        guard let name = self.txtName.text, !name.isEmpty else {
            return "Please enter your name."
        }
        
        guard let email = self.txtEmail.text, !email.isEmpty else {
            return "Please enter your email."
        }
        
        guard Constants.isValidEmail(email) else {
            return "Please enter valid email."
        }
        
        guard let username = self.txtUsername.text , !username.isEmpty else {
            return "Please enter username."
        }
        
        guard let birthday = self.txtBirthday.text , !birthday.isEmpty else {
            return "Please enter your birthday."
        }
        
        guard let password = self.txtPassword.text , !password.isEmpty else {
            return "Please enter password."
        }
        
        guard Constants.isValidPassword(password)  else {
            return Constants.AppMessages.validPassword
        }
        
        guard let confirmPassword = self.txtConfirmPassword.text , !confirmPassword.isEmpty else {
            return "Please enter confirm password."
        }
        
        guard confirmPassword == password else {
            return "Please match password and confirm password."
        }
        
        return ""
    }
    
    func openDatePicker() {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        }
        
        let calendar = Calendar.current
        let today = Date()
        if let maxDate = calendar.date(byAdding: .year, value: -18, to: today) {
            datePicker.maximumDate = maxDate
        }
        txtBirthday.inputView = datePicker
        
        let toolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: view.frame.width, height: 44))
        let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dismissDatePickerr))
        toolbar.setItems([doneButton], animated: true)
        txtBirthday.inputAccessoryView = toolbar
        
        datePicker.addTarget(self, action: #selector(dateChangedd), for: .valueChanged)
    }
    
    @objc func dateChangedd(sender: UIDatePicker) {
    }
    
    @objc func dismissDatePickerr() {
        if let datePicker = txtBirthday.inputView as? UIDatePicker {
            let formatter = DateFormatter()
            formatter.dateFormat = DateFormats.frontEndFormat.rawValue
            let dayFormatter = DateFormatter()
            dayFormatter.dateFormat = "dd"
            let monthFormatter = DateFormatter()
            monthFormatter.dateFormat = "MM"
            let yearFormatter = DateFormatter()
            yearFormatter.dateFormat = "yyyy"
            
            let day = dayFormatter.string(from: datePicker.date)
            let month = monthFormatter.string(from: datePicker.date)
            let year = yearFormatter.string(from: datePicker.date)
            
            let date = formatter.string(from: datePicker.date)
            
            txtBirthday.text = date
            
            let newFormatter = DateFormatter()
            newFormatter.dateFormat = DateFormats.backEndFormat.rawValue
        }
        txtBirthday.resignFirstResponder()
    }
    
    //MARK: - IBActions
    @IBAction func passwordHideBtnAction(_ sender: UIButton) {
        self.btnPasswordHide.isSelected = !self.btnPasswordHide.isSelected
        self.txtPassword.isSecureTextEntry = !self.btnPasswordHide.isSelected
    }
    
    @IBAction func signinBtnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func confirmPassBtnAction(_ sender: UIButton) {
        self.btnConfirmPassHide.isSelected = !self.btnConfirmPassHide.isSelected
        self.txtConfirmPassword.isSecureTextEntry = !self.btnConfirmPassHide.isSelected
    }
    
    @IBAction func goBackBtnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func uploadImageBtnAction(_ sender: UIButton) {
    }
    
    @IBAction func signupBtnAction(_ sender: UIButton) {
        if let msg = validation(), msg != "" {
            Alerts.alert(message: msg)
        } else {
            ActivityIndicator.shared.showActivityIndicator()
            
            Auth.auth().createUser(withEmail: self.txtEmail.text ?? "",
                                   password: self.txtPassword.text ?? "") { [weak self] result, error in
                guard let self = self else { return }
                
                if let error = error {
                    ActivityIndicator.shared.hideActivityIndicator()
                    print("Signup error: \(error.localizedDescription)")
                    Alerts.alert(message: "Signup failed: \(error.localizedDescription)")
                    return
                }
                
                guard let uid = result?.user.uid else { return }
                
                if let image = self.imgProfile.image {
                    self.uploadProfileImage(image, forUser: uid) { url in
                        self.saveUserData(uid: uid, imageUrl: url)
                    }
                } else {
                    self.saveUserData(uid: uid, imageUrl: nil)
                }
            }
        }
    }
    
    func saveUserData(uid: String, imageUrl: String?) {
        let db = Firestore.firestore()
        
        let userData: [String: Any] = [
            "uid": uid,
            "email": self.txtEmail.text ?? "",
            "name": self.txtName.text ?? "",
            "username": self.txtUsername.text ?? "",
            "birthday": self.txtBirthday.text ?? "",
            "profileImageUrl": imageUrl ?? "",
            "createdAt": Timestamp(date: Date())
        ]
        
        db.collection("users").document(uid).setData(userData) { error in
            ActivityIndicator.shared.hideActivityIndicator()
            
            if let error = error {
                print("Error saving user data: \(error.localizedDescription)")
                Alerts.alert(message: "Failed to save user data: \(error.localizedDescription)")
            } else {
                print("User data saved successfully")
                
                
                // Navigate to Tabbar
                Alerts.alertWithComplition("Quick Chat", message: "Account created successfully.") { value in
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }
}

//MARK: - extension for handling the textfield delegates
extension SignupVC: UITextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == txtBirthday {
            openDatePicker()
        }
    }
}

//MARK: - firebase image save methods
extension SignupVC {
    func uploadProfileImage(_ image: UIImage, forUser uid: String, completion: @escaping (_ url: String?) -> Void) {
        guard let imageData = image.jpegData(compressionQuality: 0.8) else {
            completion(nil)
            return
        }

        let storageRef = Storage.storage().reference().child("profileImages/\(uid).jpg")

        storageRef.putData(imageData, metadata: nil) { metadata, error in
            if let error = error {
                print("❌ Error uploading image: \(error.localizedDescription)")
                completion(nil)
                return
            }

            storageRef.downloadURL { url, error in
                if let url = url {
                    print("✅ Image uploaded, URL: \(url.absoluteString)")
                    completion(url.absoluteString)
                } else {
                    completion(nil)
                }
            }
        }
    }

    
    //MARK: save image url from fire storage to firestore
    func saveProfileImageUrl(_ url: URL) {
        guard let userId = Auth.auth().currentUser?.uid else { return }
        
        let db = Firestore.firestore()
        db.collection("users").document(userId).setData(["profileImageUrl": url.absoluteString], merge: true) { error in
            if let error = error {
                print("❌ Error saving profile image URL:", error.localizedDescription)
            } else {
                print("✅ Profile image URL saved successfully!")
            }
        }
    }
    
}

enum DateFormats: String {
    case dateTime         = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"  // Example: 2024-12-28T23:00:00.000Z
//    case dateYearMonthDay = "yyyy-MM-dd"          // Example: 2024-12-31
    case timeWithAMPM     = "hh:mm a"  // Example: 07:00 am
    case dateWithLikeAUG  = "MMM-dd-yyyy" // Example: Aug-15-2024
    case frontEndFormat = "MMM dd, yyyy"
    case backEndFormat = "yyyy-MM-dd"
}
