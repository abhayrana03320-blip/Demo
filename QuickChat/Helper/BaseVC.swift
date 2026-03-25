//
//  BaseVC.swift
//  Twin Travel
//
//  Created by Dharmani Apps on 17/04/25.
//

import Foundation
import UIKit
import AVFoundation
import Photos
import SafariServices

@MainActor
protocol DatePickerDelegate: AnyObject {
    func didPickDate(_ date: Date,for textField: UITextField)
}


class BaseVC: UIViewController {
    //MARK: - Variables
    var activeTextField: UITextField?
    private var pickerOverlay: UIView?
    var datePicker: UIDatePicker?
    private var pickerView = UIPickerView()
    private var dateFormatterFormat: String = "dd MMM yyyy"
    private var dateChangedCallback: ((String) -> Void)?
    weak var datePickerDelegate: DatePickerDelegate?
    
    //MARK: - class lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    //MARK: - custom Picker
//    func showCustomPicker(with options: [String], selectedValue: String? = nil, onSelect: @escaping (String) -> Void) {
//        self.pickerData = options
//        self.onSelect = onSelect
//        
//        
//        let overlay = UIView(frame: self.view.bounds)
//        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.4)
//        
//        
//        let containerHeight: CGFloat = 260
//        let container = UIView(frame: CGRect(x: 0, y: self.view.bounds.height - containerHeight, width: self.view.bounds.width, height: containerHeight))
//        container.backgroundColor = .white
//        
//        
//        let picker = UIPickerView(frame: CGRect(x: 0, y: 44, width: container.bounds.width, height: 216))
//        picker.delegate = self
//        picker.dataSource = self
//        self.pickerView = picker
//        
//        if let value = selectedValue, let index = options.firstIndex(of: value) {
//            pickerView?.selectRow(index, inComponent: 0, animated: false)
//        }
//        
//        
//        let toolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: container.bounds.width, height: 44))
//        let done = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(doneTapped))
//        let space = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
//        toolbar.setItems([space, done], animated: false)
//        
//        container.addSubview(toolbar)
//        container.addSubview(picker)
//        overlay.addSubview(container)
//        self.view.addSubview(overlay)
//        
//        self.pickerOverlay = overlay
//    }
    
    
     func isValidURL(_ urlString: String) -> Bool {
        let pattern = #"^(https?:\/\/)?([a-zA-Z0-9.-]+\.[a-zA-Z]{2,})(\/\S*)?$"#
        let regex = try! NSRegularExpression(pattern: pattern, options: .caseInsensitive)
        let range = NSRange(location: 0, length: urlString.utf16.count)
        return regex.firstMatch(in: urlString, options: [], range: range) != nil
    }
    
    // MARK: - Check Camera Permission
    func checkCameraPermission(completion: @escaping (Bool) -> Void) {
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        
        switch status {
        case .authorized:
            completion(true)
            
        case .notDetermined:
            Task {
                let granted = await AVCaptureDevice.requestAccess(for: .video)
                DispatchQueue.main.async {
                    completion(granted)
                }
            }
            
        case .denied, .restricted:
            completion(false)
            self.showSettingsAlert(message: "Camera access is denied. Please enable it in Settings.")
            
        @unknown default:
            completion(false)
            self.showSettingsAlert(message: "Camera access is denied. Please enable it in Settings.")
        }
    }
    
    func formattedItineraryTime(from timestampString: String, dateFormat: String = "h:mm a", timeZoneIdentifier: String = "Asia/Kolkata") -> String? {
        guard let timestamp = TimeInterval(timestampString) else {
            return nil
        }
        let date = Date(timeIntervalSince1970: timestamp)
        let formatter = DateFormatter()
        formatter.dateFormat = dateFormat
        formatter.timeZone = TimeZone(identifier: timeZoneIdentifier)
        return formatter.string(from: date)
    }
    
    func openFacebookApp(url: String) {
        
        guard let url = URL(string: url) else { return }
        // Works only for numeric IDs
        let profile = url.lastPathComponent
        if let _ = Int(profile),
           let appURL = URL(string: "fb://profile/\(profile)"),
           UIApplication.shared.canOpenURL(appURL) {
            UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
        } else {
            let fbUrl = "https://apps.apple.com/in/app/facebook/id284882215"
            // Facebook is not installed on the device.open app store url
            UIApplication.shared.open(URL(string: fbUrl)!, options: [:], completionHandler: nil)
        }
        
    }
    
    func openInstagramApp(url: String) {
        guard let url = URL(string: url) else { return }
        
        let username = url.lastPathComponent
        
        if let appURL = URL(string: "instagram://user?username=\(username)"),
           UIApplication.shared.canOpenURL(appURL) {
            UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
        } else {
            let instaUrl = "https://apps.apple.com/in/app/instagram/id389801252"
            UIApplication.shared.open(URL(string: instaUrl)!, options: [:], completionHandler: nil)
        }
    }
    
    
    func openYouTubeApp(url: String) {
        guard let url = URL(string: url) else { return }

           let channelID = url.lastPathComponent

           if let appURL = URL(string: "youtube://www.youtube.com/channel/\(channelID)"),
              UIApplication.shared.canOpenURL(appURL) {
               UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
           } else {
               // Fallback to App Store
               let youtubeUrl = "https://apps.apple.com/in/app/youtube-watch-listen-stream/id544007664"
               UIApplication.shared.open(URL(string: youtubeUrl)!, options: [:], completionHandler: nil)
           }
    }
    
    func openTikTokApp(url: String) {
        // Example: open video link in TikTok app
        let appURL = URL(string: "snssdk1233://\(url)")!
        
        if UIApplication.shared.canOpenURL(appURL) {
            UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
        } else {
            // Fallback to App Store
            let tiktokUrl = "https://apps.apple.com/in/app/tiktok/id835599320"
            UIApplication.shared.open(URL(string: tiktokUrl)!, options: [:], completionHandler: nil)
        }
    }
    
    func formatDOB(_ dobString: String, format: String) -> String? {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")
        
        if let date = inputFormatter.date(from: dobString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = format
            return outputFormatter.string(from: date)
        }
        return nil
    }
    
    
    func formatToTime(from isoString: String) -> String {
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        isoFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        
        let timeFormatter = DateFormatter()
        timeFormatter.dateFormat = "h:mma"
        timeFormatter.amSymbol = " AM"
        timeFormatter.pmSymbol = " PM"
        timeFormatter.timeZone = TimeZone.current
        
        if let date = isoFormatter.date(from: isoString) {
            return timeFormatter.string(from: date).uppercased()
        } else {
            return ""
        }
    }
    
    // MARK: - Check Gallery Permission
    func checkGalleryPermission(completion: @escaping (Bool) -> Void) {
        if #available(iOS 14, *) {
            let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
            
            switch status {
            case .authorized, .limited:
                completion(true)
                
            case .notDetermined:
                Task {
                    let newStatus = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
                    DispatchQueue.main.async {
                        if newStatus == .authorized || newStatus == .limited {
                            completion(true)
                        } else {
                            self.showSettingsAlert(message: "Gallery access is denied. Please enable it in Settings.")
                            completion(false)
                        }
                    }
                }
                
            case .denied, .restricted:
                DispatchQueue.main.async {
                    self.showSettingsAlert(message: "Gallery access is denied. Please enable it in Settings.")
                    completion(false)
                }
                
            @unknown default:
                DispatchQueue.main.async {
                    self.showSettingsAlert(message: "Gallery access is denied. Please enable it in Settings.")
                    completion(false)
                }
            }
        } else {
            
            let status = PHPhotoLibrary.authorizationStatus()
            
            switch status {
            case .authorized:
                completion(true)
                
            case .notDetermined:
                PHPhotoLibrary.requestAuthorization { newStatus in
                    DispatchQueue.main.async {
                        if newStatus == .authorized {
                            completion(true)
                        } else {
                            self.showSettingsAlert(message: "Gallery access is denied. Please enable it in Settings.")
                            completion(false)
                        }
                    }
                }
                
            case .denied, .restricted:
                self.showSettingsAlert(message: "Gallery access is denied. Please enable it in Settings.")
                completion(false)
                
            default:
                self.showSettingsAlert(message: "Gallery access is denied. Please enable it in Settings.")
                completion(false)
            }
        }
    }
    
    func showSettingsAlert(message: String) {
        let alertController = UIAlertController(title: "Permission Needed", message: message, preferredStyle: .alert)
        let settingsAction = UIAlertAction(title: "Settings", style: .default) { _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url)
            }
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        alertController.addAction(settingsAction)
        alertController.addAction(cancelAction)
        present(alertController, animated: true)
    }
    
    func loadImage(from urlString: String, completion: @escaping (UIImage?) -> Void) {
        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Image download error: \(error.localizedDescription)")
                completion(nil)
                return
            }
            
            guard let data = data, let image = UIImage(data: data) else {
                print("Couldn't convert data to image")
                completion(nil)
                return
            }
            
            DispatchQueue.main.async {
                completion(image)
            }
        }.resume()
    }
    
    
    func saveImageToTempDirectory(image: UIImage, completion: @escaping (URL?) -> Void) {
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileName = UUID().uuidString
        let isPNG = image.pngData() != nil
        let fileExtension = isPNG ? "png" : "jpeg"
        let imageData = isPNG ? image.pngData() : image.jpegData(compressionQuality: 0.2)
        let destinationURL = tempDirectory.appendingPathComponent("\(fileName).\(fileExtension)")
        
        do {
            try imageData?.write(to: destinationURL)
            completion(destinationURL)
        } catch {
            print("Error saving image: \(error)")
            completion(nil)
        }
    }
    
    func openTermsAndConditions(url: String) {
        guard let url = URL(string: url) else {
            print("Invalid URL")
            return
        }
        let safariVC = SFSafariViewController(url: url)
        present(safariVC, animated: true, completion: nil)
    }
}


