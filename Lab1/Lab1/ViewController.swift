import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet var tableview1 : UITableView!
   
    var Array1 : [String] = []
   
    override func viewDidLoad() {
        super.viewDidLoad()
       
        Array1 = ["Ashok" , "Bhaskar" , "Chaitra"]
       
        tableview1.delegate = self
       
        tableview1.dataSource = self
       
        // Do any additional setup after loading the view.
    }
   
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
   
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Array1.count
    }
   
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "identifier1", for: indexPath)
        cell.textLabel?.text = Array1[indexPath.row]
        cell.backgroundColor = .yellow
        cell.accessoryType = .detailDisclosureButton
        return cell
    }
   
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedName = Array1[indexPath.row]
       
        print("Clicked on: \(selectedName)")
       
        let alert = UIAlertController(
            title : "You Clicked",
            message: selectedName,
            preferredStyle: .alert
        )
       
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        self.present(alert, animated:true)
       
        tableView.deselectRow(at: indexPath, animated: true)
       
    }
   

}
