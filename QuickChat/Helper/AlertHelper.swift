import Foundation
import UIKit

typealias Alerts = AlertsHelper

@MainActor
class AlertsHelper {
    
    private static var root: UIViewController? {
        return UIApplication.topViewController()
    }
    
    static func alert(message: String, title: String = "QuickChat") {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let OKAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alertController.addAction(OKAction)
        AlertsHelper.root?.present(alertController, animated: true, completion: nil)
    }
    
    static func alertWithComplition(_ title: String, message:String,success:@escaping (_ value:Bool)->Void){
        let alertView = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        alertView.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: { (act) in
            
            success(true)
            
        }))
        
        AlertsHelper.root?.present(alertView, animated: true, completion: nil)
    }
    
}

extension UIApplication {
    class func topViewController(controller: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let navigationController = controller as? UINavigationController {
            return topViewController(controller: navigationController.visibleViewController)
        }
        if let tabController = controller as? UITabBarController {
            if let selected = tabController.selectedViewController {
                return topViewController(controller: selected)
            }
        }
        if let presented = controller?.presentedViewController {
            return topViewController(controller: presented)
        }
        return controller
    }
    
}
