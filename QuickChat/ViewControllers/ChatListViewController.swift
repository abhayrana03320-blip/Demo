//
//  ChatListViewController.swift
//  QuickChat
//
//  Created by Abhay Rana on 29/10/25.
//

import UIKit
import Firebase
import FirebaseFirestore
import FirebaseAuth

class ChatListViewController: UIViewController ,Test{
    
    @IBOutlet weak var lblNoChat: UILabel!
    @IBOutlet weak var topViewNavBar: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var usersTableView: UITableView!
    
    let db = Firestore.firestore()
    var users: [User] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        customizeUI()
        // Call fetchData from your overridden implementation
        self.fetchData()
    }
    
    // Provide your new implementation here
    func fetchData() {
        print("data fetcheddddd")
        // If you want to kick off loading here, you can:
        // fetchUsers()
    }
    
    //MARK: - class methods
    func customizeUI() {
        self.usersTableView.register(UINib(nibName: "usersTableViewCell", bundle: nil), forCellReuseIdentifier: "usersTableViewCell")
        self.usersTableView.delegate = self
        self.usersTableView.dataSource = self
        self.topViewNavBar.addBottomShadow()
        fetchUsers()
    }
    
    func fetchUsers() {
        // Ensure ActivityIndicator is shown on the main thread
        DispatchQueue.main.async {
            ActivityIndicator.shared.showActivityIndicator()
        }

        db.collection("users").getDocuments(source: .default) { [weak self] snapshot, error in
            guard let self = self else { return }

            if let error = error {
                print("Error fetching users: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    ActivityIndicator.shared.hideActivityIndicator()
                }
                return
            }

            guard let documents = snapshot?.documents else { return }

            var tempUsers: [User] = []

            let currentUserId = Auth.auth().currentUser?.uid ?? ""

            // Step 1: Make User List
            for doc in documents {
                let data = doc.data()
                guard let name = data["name"] as? String,
                      let email = data["email"] as? String,
                      let uid = data["uid"] as? String ,
                      let username = data["username"] as? String,
                      let birthday = data["birthday"] as? String else { continue }

                if uid != currentUserId {
                    var user = User(uid: uid, name: name, email: email, username: username, profileImageUrl: "", birthday: birthday)
                    tempUsers.append(user)
                }
            }

            // Step 2: Fetch last message for each user
            let dispatchGroup = DispatchGroup()

            for i in 0..<tempUsers.count {
                dispatchGroup.enter()
                
                let otherUserId = tempUsers[i].uid
                let uids = [currentUserId, otherUserId].sorted()
                let chatId = uids.joined()

                self.db.collection("chats").document(chatId)
                    .collection("messages")
                    .order(by: "timestamp", descending: true)
                    .limit(to: 1)
                    .getDocuments { snapshot, error in
                        if let lastMessage = snapshot?.documents.first {
                            let data = lastMessage.data()
                            tempUsers[i].lastMessage = data["text"] as? String
                            tempUsers[i].lastMessageTimestamp = data["timestamp"] as? Timestamp
                        }
                        dispatchGroup.leave()
                    }
            }

            // Step 3: After all chats fetched, sort by timestamp
            dispatchGroup.notify(queue: .main) {
                let sorted = tempUsers.sorted(by: { (u1, u2) -> Bool in
                    let t1 = u1.lastMessageTimestamp?.dateValue() ?? Date.distantPast
                    let t2 = u2.lastMessageTimestamp?.dateValue() ?? Date.distantPast
                    return t1 > t2
                })

                self.users = sorted
                self.usersTableView.reloadData()
                ActivityIndicator.shared.hideActivityIndicator()
            }
        }
    }

    func generateChatId(for uid1: String, and uid2: String) -> String {
        return [uid1, uid2].sorted().joined(separator: "_")
    }

}

//MARK: - extension for handling UITableview delegate and datasource
extension ChatListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = self.usersTableView.dequeueReusableCell(withIdentifier: "usersTableViewCell") as! usersTableViewCell
        cell.lblName.text = users[indexPath.row].name
        if let lastMessage = users[indexPath.row].lastMessage {
            cell.lblEmail.text = lastMessage
        } else {
            cell.lblEmail.text = "Start a chat"
        }
        if let timestamp = users[indexPath.row].lastMessageTimestamp {
            cell.lblTime.text = formatTimestamp(timestamp)
        } else {
            cell.lblTime.text = ""
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyBoard = UIStoryboard(name: "Chat", bundle: nil)
        let vc = storyBoard.instantiateViewController(withIdentifier: "ChattingViewController") as! ChattingViewController
        vc.userData = users[indexPath.row]
        if let chat = users[indexPath.row].lastMessage {
            vc.noChat = false
        } else {
            vc.noChat = true
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func formatTimestamp(_ timestamp: Timestamp) -> String {
        let date = timestamp.dateValue()
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        let calendar = Calendar.current

        if calendar.isDateInToday(date) {
            formatter.dateFormat = "h:mm a" // e.g. 3:42 PM
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            formatter.dateFormat = "MMM d" // e.g. Nov 5
        }

        return formatter.string(from: date)
    }

}


protocol Test {
    func fetchData()
}

extension Test {
    func fetchData() {
        print("Data fetched")
    }
}
