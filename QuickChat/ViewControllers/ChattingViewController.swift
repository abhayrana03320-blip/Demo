//
//  ChattingViewController.swift
//  QuickChat
//
//  Created by Abhay Rana on 29/10/25.
//

import UIKit
import GrowingTextView
import FirebaseFirestore
import FirebaseAuth
import TOCropViewController
import IQKeyboardManagerSwift


struct Message {
    let senderId: String
    let text: String
    let timestamp: Timestamp

    var date: Date {
        timestamp.dateValue()
    }
}


class ChattingViewController: BaseVC {

    //MARK: - IBOutlets
    @IBOutlet weak var lblNoChat: UILabel!
    @IBOutlet weak var btnSend: UIButton!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var topNavBAr: UIView!
    @IBOutlet weak var txtMsg: GrowingTextView!
    @IBOutlet weak var userChatTableView: UITableView!
    
    var userData: User?
    var otherUserId: String!
    var chatId: String!
    var messages: [Message] = []
    var messagesByDate: [(date: Date, messages: [Message])] = []
    var currentUserID: String = ""
    var noChat: Bool = false
    let db = Firestore.firestore()

    //MARK: - class lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        customizeUI()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        IQKeyboardManager.shared.isEnabled = true
    }
    
    func customizeUI() {
        self.userChatTableView.showsVerticalScrollIndicator = false
        self.navigationController?.setNavigationBarHidden(true, animated: false)
        IQKeyboardManager.shared.isEnabled = false
        self.userChatTableView.register(UINib(nibName: "usersTableViewCell", bundle: nil), forCellReuseIdentifier: "usersTableViewCell")
        self.userChatTableView.register(UINib(nibName: "LeftChatCell", bundle: nil), forCellReuseIdentifier: "LeftChatCell")
        self.userChatTableView.register(UINib(nibName: "RightChatCell", bundle: nil), forCellReuseIdentifier: "RightChatCell")
        self.userChatTableView.register(UINib(nibName: "LeftChatImageCell", bundle: nil), forCellReuseIdentifier: "LeftChatImageCell")
        self.userChatTableView.register(UINib(nibName: "RightChatImageCell", bundle: nil), forCellReuseIdentifier: "RightChatImageCell")
        self.userChatTableView.register(UINib(nibName: "ChatHeaderCell", bundle: nil), forCellReuseIdentifier: "ChatHeaderCell")
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        self.userChatTableView.delegate = self
        self.userChatTableView.dataSource = self
        self.lblUserName.text = userData?.name
        guard let currentUserId = Auth.auth().currentUser?.uid else { return }
        currentUserID = currentUserId
        self.topNavBAr.addBottomShadow()
        
        // Create a unique chat ID by combining both UIDs
        otherUserId = userData?.uid
        let uids = [currentUserId, otherUserId].sorted()
        chatId = uids.joined()
        self.lblNoChat.isHidden = self.noChat ? false : true
        fetchMessages()
    }
    
    @objc func keyboardWillShow(notification: Notification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            if self.view.frame.origin.y == 0 {
                self.bottomConstraint.constant = keyboardSize.height
                self.scrollToBottom(isScrolled: true)
            }
            UIView.animate(withDuration: 0.3,
                                  delay: 0,
                                  options: .curveEaseOut,
                                  animations: {
                       self.view.layoutIfNeeded()
                   }, completion: nil)
        }
    }
    
    @objc func keyboardWillHide(notification: Notification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            self.bottomConstraint.constant = 0
            UIView.animate(withDuration: 0.3,
                               delay: 0,
                               options: .curveEaseOut,
                               animations: {
                    self.view.layoutIfNeeded()
                }, completion: nil)
        }
    }

    func fetchMessages() {
        db.collection("chats").document(chatId).collection("messages")
            .order(by: "timestamp", descending: false)
            .addSnapshotListener { [weak self] snapshot, error in
                if let error = error {
                    print("Error fetching messages: \(error.localizedDescription)")
                    return
                }

                guard let documents = snapshot?.documents else { return }

                let messages: [Message] = documents.compactMap { doc in
                    let data = doc.data()
                    guard let senderId = data["senderId"] as? String,
                          let text = data["text"] as? String,
                          let timestamp = data["timestamp"] as? Timestamp else { return nil }
                    return Message(senderId: senderId, text: text, timestamp: timestamp)
                }

                // Group by date (only the day part)
                let grouped = Dictionary(grouping: messages) { (message) -> Date in
                    let date = message.date
                    return Calendar.current.startOfDay(for: date)
                }

                // Sort by date ascending
                let sorted = grouped.sorted(by: { $0.key < $1.key })
                self?.messagesByDate = sorted.map { (key, value) in
                    (date: key, messages: value)
                }

                DispatchQueue.main.async {
                    self?.userChatTableView.reloadData()

                    // Scroll to last message
                    if let lastSection = self?.messagesByDate.count, lastSection > 0,
                       let lastRow = self?.messagesByDate[lastSection - 1].messages.count, lastRow > 0 {
                        let indexPath = IndexPath(row: lastRow - 1, section: lastSection - 1)
                        self?.userChatTableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
                    }
                }
            }
    }


    func sendMessage(chatId: String, text: String, otherUserId: String) {
        guard let currentUserId = Auth.auth().currentUser?.uid else {
            ActivityIndicator.shared.hideActivityIndicator()
            print("❌ User not logged in")
            return
        }

        let db = Firestore.firestore()
        let chatRef = db.collection("chats").document(chatId)
        
        // Define the message data
        let messageData: [String: Any] = [
            "senderId": currentUserId,
            "text": text,
            "timestamp": Timestamp(date: Date())
        ]
        
        chatRef.setData([
            "participants": [currentUserId, otherUserId],
            "createdAt": Timestamp(date: Date())
        ], merge: true) { error in
            if let error = error {
                DispatchQueue.main.async {
                    ActivityIndicator.shared.hideActivityIndicator()
                }
                print("❌ Error creating chat:", error.localizedDescription)
            } else {
                chatRef.collection("messages").addDocument(data: messageData) { error in
                    DispatchQueue.main.async {
                        ActivityIndicator.shared.hideActivityIndicator()
                    }
                    if let error = error {
                        print("❌ Error sending message:", error.localizedDescription)
                    } else {
                        print("✅ Message sent successfully!")
                        DispatchQueue.main.async {
                            self.txtMsg.text = ""
                        }
                    }
                }
            }
        }
    }
    
    func scrollToBottom(isScrolled: Bool) {
        guard isTableScrolled() == false || isScrolled == true else { return }
        guard !messagesByDate.isEmpty else { return }
        
        let lastSectionIndex = messagesByDate.count - 1
        let lastSection = messagesByDate[lastSectionIndex]
        
        guard !lastSection.messages.isEmpty else { return }
        
        let lastRowIndex = lastSection.messages.count - 1
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            let indexPath = IndexPath(row: lastRowIndex, section: lastSectionIndex)
            self.userChatTableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
        }
    }
    
    func isTableScrolled() -> Bool {
        return (self.userChatTableView.contentOffset.y < (self.userChatTableView.contentSize.height - UIScreen.main.bounds.height))
    }

   
    @IBAction func goBackBtnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func sendMsgBtnAction(_ sender: UIButton) {
        guard let currentUserId = Auth.auth().currentUser?.uid,
                      let text = txtMsg.text, !text.isEmpty else {
            Alerts.alert(message: "Please type a message first.")
            return
        }
        ActivityIndicator.shared.showActivityIndicator()
        sendMessage(chatId: chatId, text: text, otherUserId: otherUserId)
                
    }
    
    @IBAction func addMediaBtnAction(_ sender: UIButton) {
    }
}

extension ChattingViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return messagesByDate.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return messagesByDate[section].messages.count
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = self.userChatTableView.dequeueReusableCell(withIdentifier: "ChatHeaderCell") as! ChatHeaderCell
        cell.lblTitle.text = formattedDateHeader(for: messagesByDate[section].date)
        return cell
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let model = messagesByDate[indexPath.section].messages[indexPath.row]
        if model.senderId == self.currentUserID {
            let cell = self.userChatTableView.dequeueReusableCell(withIdentifier: "RightChatCell") as! RightChatCell
            cell.lblMessage.text = model.text
            cell.selectionStyle = .none
            cell.lblTime.text = formattedTime(from: model.timestamp)
            return cell
        } else {
            let cell = self.userChatTableView.dequeueReusableCell(withIdentifier: "LeftChatCell") as! LeftChatCell
            cell.lblMessage.text = model.text
            cell.lblUserName.text = userData?.name
            cell.selectionStyle = .none
            cell.lblTime.text = formattedTime(from: model.timestamp)
            return cell
        }
    }
    
    func formattedDateHeader(for date: Date) -> String {
        let calendar = Calendar.current
        
        if calendar.isDateInToday(date) {
            return "Today"
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            return formatter.string(from: date)
        }
    }

}

extension ChattingViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func presentImagePicker() {
        let actionSheet = UIAlertController(title: "Select Media", message: "Choose an option", preferredStyle: .actionSheet)
        
        
        actionSheet.addAction(UIAlertAction(title: "Camera", style: .default, handler: { _ in
            self.checkCameraPermission { status in
                if status {
                    self.openCamera()
                } else {
                }
            }
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Photo Library", style: .default, handler: { _ in
            self.checkGalleryPermission { status  in
                if status {
                    self.openGallery()
                } else {
                }
            }
            
        }))
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        actionSheet.addAction(cancelAction)
        
        present(actionSheet, animated: true)
    }
    
    func openCamera() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            let picker = UIImagePickerController()
            picker.delegate = self
            picker.sourceType = .camera
            picker.mediaTypes = ["public.image"]
            picker.videoQuality = .typeHigh
            present(picker, animated: true)
        } else {
            showAlert(message: "Camera is not available.")
        }
    }
    
    func openGallery() {
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            let picker = UIImagePickerController()
            picker.delegate = self
            picker.sourceType = .photoLibrary
            picker.mediaTypes = ["public.image"]
            present(picker, animated: true)
        } else {
            showAlert(message: "Photo Library is not available.")
        }
    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[.originalImage] as? UIImage {
            DispatchQueue.main.async {
                let cropViewController = TOCropViewController(image: selectedImage)
                cropViewController.delegate = self
                cropViewController.aspectRatioPreset = .presetSquare
                cropViewController.aspectRatioLockEnabled = true
                cropViewController.resetAspectRatioEnabled = false
                cropViewController.minimumAspectRatio = 1.0
                cropViewController.customAspectRatio = CGSize(width: 1, height: 1)
                
                self.present(cropViewController, animated: true) {
                }
            }
        }
        dismiss(animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true)
    }
    
    // Show Alert
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension ChattingViewController: TOCropViewControllerDelegate {
    nonisolated func cropViewController(_ cropViewController: TOCropViewController, didCropTo image: UIImage, with cropRect: CGRect, angle: Int) {
        DispatchQueue.main.async {
            cropViewController.dismiss(animated: true, completion: nil)
            self.saveImageToTempDirectory(image: image) { savedURL in
                if let savedURL = savedURL {
                    print("Image saved at: \(savedURL)")
                    if let image = UIImage(contentsOfFile: savedURL.path) {
                        if let url = URL(string: savedURL.path) {
                        }
                    }
                }
            }
        }
    }
    
    nonisolated func cropViewController(_ cropViewController: TOCropViewController, didFinishCancelled cancelled: Bool) {
        DispatchQueue.main.async {
            cropViewController.dismiss(animated: true, completion: nil)
        }
    }
}

func formattedTime(from timestamp: Timestamp) -> String {
    let date = timestamp.dateValue()
    let formatter = DateFormatter()
    formatter.dateFormat = "h:mm a"   // Example: 10:30 PM
    formatter.amSymbol = "am"
    formatter.pmSymbol = "pm"
    return formatter.string(from: date)
}

extension UIView {
    func addBottomShadow(
           color: UIColor = .black,
           opacity: Float = 0.08,
           radius: CGFloat = 1.8,
           offset: CGSize = CGSize(width: 0, height: 1.8)
       ) {
           self.layer.shadowColor = color.cgColor
           self.layer.shadowOpacity = opacity
           self.layer.shadowOffset = offset
           self.layer.shadowRadius = radius
           self.layer.masksToBounds = false
       }
}
