import UIKit
import CoreData

class ViewController: UIViewController {

    @IBOutlet var nameTextField: UITextField!
    @IBOutlet var addressTextField: UITextField!
    @IBOutlet var phoneTextField: UITextField!
    @IBOutlet var emailTextField: UITextField!
    
    @IBOutlet var statusLabel: UILabel!
    
    let appDelegate = UIApplication.shared.delegate as! AppDelegate

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    // SAVE DATA
    @IBAction func saveButtonClick(_ sender: UIButton) {
        
        let context = appDelegate.persistentContainer.viewContext
        
        let entity = NSEntityDescription.entity(forEntityName: "PersonDetails", in: context)!
        
        let newUser = NSManagedObject(entity: entity, insertInto: context)
        
        newUser.setValue(nameTextField.text, forKey: "name")
        newUser.setValue(addressTextField.text, forKey: "address")
        newUser.setValue(phoneTextField.text, forKey: "phone")
        newUser.setValue(emailTextField.text, forKey: "email")
        
        do {
            try context.save()
            
            nameTextField.text = ""
            addressTextField.text = ""
            phoneTextField.text = ""
            emailTextField.text = ""
            
            statusLabel.text = "Contact Saved Successfully"
            
        } catch {
            print("Failed saving")
            statusLabel.text = "Failed to Save Contact"
        }
    }

    // FIND DATA
    @IBAction func findButtonClick(_ sender: UIButton) {
        
        let context = appDelegate.persistentContainer.viewContext
        
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "PersonDetails")
        
        request.predicate = NSPredicate(format: "name == %@", nameTextField.text!)
        
        do {
            let result = try context.fetch(request)
            
            if result.count > 0 {
                for data in result as! [NSManagedObject] {
                    
                    addressTextField.text = data.value(forKey: "address") as? String
                    phoneTextField.text = data.value(forKey: "phone") as? String
                    emailTextField.text = data.value(forKey: "email") as? String
                }
                
                statusLabel.text = "Matches found: \(result.count)"
                
            } else {
                statusLabel.text = "No Match Found"
            }
            
        } catch {
            print("Failed")
            statusLabel.text = "Fetch Failed"
        }
    }
}
