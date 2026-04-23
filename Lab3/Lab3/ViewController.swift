import UIKit

class ViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {

    @IBOutlet var pickerView1: UIPickerView!
   
    // Using a let constant for data that doesn't change
    let statesArray = ["Karnataka", "Kerala", "Uttar Pradesh", "Tamil Nadu", "Himachal Pradesh"]
    let capitalsArray = ["Bengaluru", "Thiruvanantapuram", "Lucknow", "Chennai", "Shimla"]
   
    override func viewDidLoad() {
        super.viewDidLoad()
       
        // Safety check: This will print a clear message instead of crashing
        guard pickerView1 != nil else {
            print("Error: pickerView1 is not connected in Storyboard!")
            return
        }
       
        pickerView1.delegate = self
        pickerView1.dataSource = self
    }

    // MARK: - UIPickerView DataSource
   
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
   
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return statesArray.count
    }
   
    // MARK: - UIPickerView Delegate
   
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return statesArray[row]
    }
   
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        let state = statesArray[row]
        let capital = capitalsArray[row]
       
        let alert = UIAlertController(
            title: "CAPITAL IS",
            message: "\(state) Capital city is \(capital)",
            preferredStyle: .alert
        )
       
        alert.addAction(UIAlertAction(title: "DONE!!", style: .default, handler: nil))
       
        self.present(alert, animated: true, completion: nil)
    }
}
