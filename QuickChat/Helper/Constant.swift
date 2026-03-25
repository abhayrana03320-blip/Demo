//
//  Constant.swift
//  Twin Travel
//
//  Created by Dharmani Apps on 16/04/25.
//

import Foundation
import UIKit

typealias kMessages = Constants.AppMessages
typealias kScreenTypeDes = Constants.ScreenTypeDescription
typealias profiles = Constants.ProfileTypes
typealias likeDislikeMaybe = Constants.LikeDislikeMaybeTypes

@MainActor
class Constants: NSObject {
    
    static var shared = Constants()
    
    static var window: UIWindow?
    
    
    struct AppMessages {
        static let alert = "Alert"
        static let success = "Success"
        static let emailVerificationTitle = "Email Verification"
        static let statusCode = "statusCode"
        static let error = "error"
        static let message = "message"
        static let selectImage = "Please select profile image"
        static let selectEventImage = "Please select event image"
        static let name = "Please enter name"
        static let username = "Please enter username"
        static let title = "Please enter title"
        static let Bio = "Please enter bio"
      
        static let link = "Please enter link"
        static let firstName = "Please enter your first name"
        static let lastName = "Please enter your last name"
        static let validLastName = "Please enter valid last name"
        static let validUserNAme = "Username does not contain special characters."
        static let validPassword = "Password must contain at least one uppercase letter, one lowercase letter, one number, and one special character."

        static let phone = "Please enter your phone number"
        static let validPhone = "Please enter valid phone number"
        static let email = "Please enter your email"
        static let validEmail = "Please enter valid email."
        static let verifyEmail = "Please verify your email first to continue."
        static let password = "Please enter your password"
        static let workoutDes = "Please enter workout description"
        static let workoutTitle = "Please enter workout title"
        static let passwordLength = "Please enter atleast 8 characters in password"
        static let passwordMismatch = "The confirmation password does not match."
        static let repasswordLength = "Please enter atleast 8 characters in confirm password"
        static let currentPassword = "Please enter current password"
        static let newPassword = "Please enter new password"
        static let Tittle = "Please enter title"
        static let confirmPassword = "Please enter confirm password"
        static let updateProfile = "Profile updated sucessfully"
        static let currentPasAlert = "Password must be 8–16 characters long, include at least one uppercase letter, one lowercase letter, one number, and one special character (e.g., @, #, $)."
        static let newPasAlert = "Password must be 8-16 characters long, including an uppercase, lowercase letter, number and special character."

        static let privacyPolicy = "Please agree to the Terms & Conditions and Privacy Policy to proceed."//"Please select terms and conditions & privacy policy"
        static let validName = "Name cannot exceed more than 25 characters."
        static let validUSerNameLength = "Username cannot exceed more than 50 characters."

        static let validBio = "Bio cannot exceed more than 200 characters"

        static let contact = "Please enter contact number"
        static let msg = "Please enter message"
        static let requestDeny = "Requires speech recognition authorization permission"
        static let selectPlan = "Please select a plan"
        static let birthday = "Please select Date of birth"
        static let gender = "Please select gender"
        static let pronoun = "Please select Pronouns"
        static let location = "Please select location"
        static let interest = "Please select interest"
        static let samePassword = "New password cannot be the same as the current password"
        static let matchPassword = "New password and confirm password do not match"
        static let missingPhoneOrEmail = "Please provide either a phone number or an email address."
        static let phoneOrEmailRequired = "At least one of the fields, phone number or email, must be filled and valid."
        
        static let sexual = "Please select sexual orientation"
        static let employment = "Please select employment status"
        static let filedOfWork = "Please select filed of work"
        static let industry = "Please select industry"
        static let levelOfSeniority = "Please select level of seniority"
        static let hopingToFind = "Please select hoping to find"
        static let height = "Please select height"
        static let qualities = "Please select qualities"
        static let drinking = "Please select an option regarding your drinking"
        static let smoking = "Please select an option regarding your smoking"
        static let haveKids = "Please select have kids"
        static let aspirations = "Please select future family aspirations"
        static let about = "Please enter some thing about yourself"
        static let imageSelected = "Please select image"
        
        static let failedToResend = "Failed to resend OTP. Please try again."
        static let enterOtp = "Please enter OTP."
        static let validOtp = "Please enter valid OTP."
        static let wrongOtp = "Wrong OTP please check again."
        static let invalidTry = "Invalid OTP, please try again."
        static let selectIntraction = "Please select intraction type."
        static let otherText = "Please enter other text."
        static let verifyPhone = "Please verify phone number."
        static let invalidNumberFormat = "Invalid phone number format."
        static let otpSentSuccess = "A new OTP has been sent to your number."
        static let phoneAlreadyVerified = "Your phone number is already verified."
        static let editPhoneNumber = "You can easily add your phone number by editing your profile"
        static let selectSlots = "Please select slots"
        static let selectCallType = "Please call type"
        static let selectReportReason = "Please select report reason"
        static let selectUser = "Please select user"
        static let timeSlotSlectionError = "Please add atleast one slot"
        static let fllCurrentSlot = "Cannot add a new slot. Please fill in the start and end time of the current slot."
        static let correctTimeSlot = "Please add correct time for slots"
        static let atLeastOneDay = "Please add atleast one day slot"
        static let noInternetConnection = "No internet connection detected. Please check your network and try again."
        static let reachedMaxSets = "You have reached max number of sets for an exercise."
        
        
        static let choosePlan                  = "Please choose a plan to continue."
        static let subscriptionProducts        = "Unable to fetch plans, Please try again later."
        static let selectService               = "Please select service."


    }
    
    struct ScreenTypeDescription {
        static let tellAboutYourself = "Tell Us About Yourself"
        static let tellAboutYourselfDes = "This section helps us understand you better so we can connect you with the perfect travel buddy! Please provide accurate information. Your height and languages spoken will help us find someone who you'll feel comfortable and can easily communicate with. Your bio is a great way to share a little more about your personality and travel style!"
        
        static let customizeTravel = "Customize Your Travel Experience"
        static let customizeTravelDes = "This section lets you tell us what you're looking for in a trip! By selecting your travel preferences, interests, and budget, we can narrow down the options and find you a travel buddy whose style and expectations align with yours."
        
        static let verifyIdentity = "Verify Your Identity"
        static let verifyIdentityDes = "To ensure the safety and authenticity of our community, we require a live selfie. This step helps us verify that you're a real traveler, adding an extra layer of security for everyone looking for a travel buddy. Just follow the on-screen instructions to take your selfie!"
        
        static let enhanceSecurity = "Enhance Your Security"
        static let enhanceSecurityDes = "To further enhance trust and safety within our community, we encourage you to upload a government-issued ID. This optional step provides an extra layer of verification and helps other travelers feel more secure when connecting with you. You can upload images of the front and back of your ID. Your information will be kept confidential."
    }
    
    struct ProfileTypes {
        
        static let Business = "Business"
        static let Dating = "Dating"
        static let Social = "Social"
        
    }
    
    struct CallType {
        
        static let Audio = "Audio"
        static let Video = "Video"
        
    }
    
    struct BookingStatus {
        static let Accepted = "Accepted"
        static let Declined = "Declined"
    }
    
    struct InvitationStatus {
        static let Accepted = "Accepted"
        static let Pending = "Pending"
    }
    
    struct LikeDislikeMaybeTypes {
        
        static let like = "like"
        static let dislike = "dislike"
        static let mayBe = "maybe"
    }
    
    struct NotificationCenterKeys{
        
        static let updateSchedules = "updateSchedulesWithNotification"
        static let updateChatListing = "updateChatListingWithNotification"
        
    }
    
    struct PlaceholderImages{
        static let profilePlaceholder = UIImage(named: "ic_placeHolder")
        static let imagePlaceHolder = UIImage(named: "imagePlaceHolder")
    }
    
    
    struct MessageTypes {
        
        static let text = 1
        static let image = 2
        static let video = 3
        static let link = 4
    }
    
    
    static func isValidEmail(_ email:String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: email)
    }
    
    static func isValidAge(_ dateString: String) -> Bool {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")

        guard let birthDate = formatter.date(from: dateString) else {
            return false
        }

        let calendar = Calendar.current
        let now = Date()
        let ageComponents = calendar.dateComponents([.year], from: birthDate, to: now)

        guard let age = ageComponents.year else { return false }

        return age >= 18 && age <= 70
    }
    
    static func isValidPhone(_ phone: String) -> Bool {
        let phoneRegex = "^[0-9+]{0,1}+[0-9]{5,16}$"
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: phone)
    }
    
    
   static func isStringEmptyAfterTrimmingWhitespace(_ string: String?) -> Bool {
        guard let trimmedString = string?.trimmingCharacters(in: .whitespaces) else {
            return true // Treat nil as empty
        }
        return trimmedString.isEmpty
    }
    
    static func isValidUsername(_ username: String) -> Bool {
           // Regular expression to match invalid characters
           let invalidCharsRegex = "[ ,:;\\\\()<>@]"
           
           if username.range(of: invalidCharsRegex, options: .regularExpression) != nil {
               return false // Invalid character found
           }
           
           return true
       }
    
    static  func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[!@#$%^&*()_+={}\\[\\]:;\"'<>,.?/~`|\\\\-])[A-Za-z\\d!@#$%^&*()_+={}\\[\\]:;\"'<>,.?/~`|\\\\-]{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)
    }
    static  func isValidEmailCheck(_ email: String) -> Bool {
        let emailRegex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+(\.[A-Za-z]{2,})$"#
        guard let range = email.range(of: emailRegex, options: .regularExpression) else {
            return false
        }
        
        // Check if the domain part contains consecutive dots
        let domainPart = email.components(separatedBy: "@").last ?? ""
        if domainPart.contains("..") {
            return false
        }
        
        return true
    }
   static func validateGenericString(_ string: String) -> Bool {
        return string.range(of: ".*[^A-Za-z].*", options: .regularExpression) == nil
    }
    
    
   static func parseDate(from string: String) -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        return dateFormatter.date(from: string)
    }
    
    static func randomString(length: Int) -> String {
        let letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        return String((0..<length).map{ _ in letters.randomElement()! })
    }
    
//    static func secondsSinceEpochWithTimeZone() -> Int {
//        let currentDate = Date()
//        let currentTimeZone = TimeZone.current
//        let timeZoneOffsetInSeconds = currentTimeZone.secondsFromGMT(for: currentDate)
//        let currentTimeInterval = currentDate.timeIntervalSince1970
//        let totalSecondsWithTimeZone = currentTimeInterval + Double(timeZoneOffsetInSeconds)
//        return Int(totalSecondsWithTimeZone)
//    }
    
    static func secondsSinceEpochInGMT() -> Int {
        let currentDate = Date()
        let gmtTimeZone = TimeZone(secondsFromGMT: 0)!
        let timeZoneOffsetInSeconds = gmtTimeZone.secondsFromGMT(for: currentDate)
        let currentTimeInterval = currentDate.timeIntervalSince1970
        let totalSecondsInGMT = currentTimeInterval + Double(timeZoneOffsetInSeconds)
        return Int(totalSecondsInGMT)
    }

    
   static func convertToTimestamp(from dateString: String, withFormat format: String = "MMM dd, yyyy HH:mm", timeZone: TimeZone = TimeZone(abbreviation: "UTC")!) -> Int? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.timeZone = timeZone
        
        if let date = dateFormatter.date(from: dateString) {
            return Int(date.timeIntervalSince1970)
        } else {
            print("Invalid date format")
            return nil
        }
    }
}

extension Notification.Name {
    static let didReceiveLiveLocation = Notification.Name("didReceiveLiveLocation")
    static let didReceiveCurrentUserLocation = Notification.Name("didReceiveCurrentUserLocation")
    static let didReceiveLocationStop = Notification.Name("didReceiveLocationStop")
    static let didReceiveLocationTimeExpired = Notification.Name("didReceiveLocationTimeExpired")
    static let profileUpdated = Notification.Name("profileUpdated")
    static let newMessageReceived = Notification.Name("newMessageReceived")
}



