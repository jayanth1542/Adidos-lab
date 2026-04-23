import UIKit
import UserNotifications

class ViewController: UIViewController, UNUserNotificationCenterDelegate {

    @IBOutlet var localNotificationButton: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Request permission
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { allowed, error in
            if allowed {
                print("Permission granted")
            } else {
                print("Permission denied")
            }
        }
        
        // Set delegate
        UNUserNotificationCenter.current().delegate = self
    }

    @IBAction func localNotificationButtonClick(_ sender: UIButton) {
        
        // Notification content
        let content = UNMutableNotificationContent()
        content.title = "JAIN UNIVERSITY"
        content.subtitle = "Apple's iOS LAB"
        content.body = "We are learning Local Notifications"
        content.badge = 1
        
        // Trigger after 5 seconds
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        
        // Request
        let request = UNNotificationRequest(identifier: "LocalNotificationDemo", content: content, trigger: trigger)
        
        // Add notification
        UNUserNotificationCenter.current().add(request, withCompletionHandler: nil)
    }

    // Show notification even when app is in foreground
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        
        completionHandler([.alert, .sound, .badge])
    }
}
