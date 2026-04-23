import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet var tableView1: UITableView!

    var tableDataArray: [String] = []
    var tableImagesArray: [String] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        tableDataArray = ["Mumbai", "Bangalore", "Hyderabad"]
        tableImagesArray = ["City1.jpg", "city2.jpg", "city3.jpg"]

        tableView1.delegate = self
        tableView1.dataSource = self
    }

    // MARK: - Table View Methods

    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return tableDataArray.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "identifier1", for: indexPath)

        cell.textLabel?.text = tableDataArray[indexPath.row]
        cell.imageView?.image = UIImage(named: tableImagesArray[indexPath.row])

        cell.backgroundColor = .gray
        cell.accessoryType = .detailDisclosureButton

        return cell
    }

    func tableView(_ tableView: UITableView,
                   titleForHeaderInSection section: Int) -> String? {
        return "City Names"
    }

    func tableView(_ tableView: UITableView,
                   titleForFooterInSection section: Int) -> String? {
        return "City Names End"
    }

    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        let storyboard1 = UIStoryboard(name: "Main", bundle: nil)

        let nextScreen = storyboard1.instantiateViewController(withIdentifier: "secondScreen") as! SecondViewController

        nextScreen.getname = tableDataArray[indexPath.row]
        nextScreen.getImage = UIImage(named: tableImagesArray[indexPath.row])!

        self.navigationController?.pushViewController(nextScreen, animated: true)
    }
}
