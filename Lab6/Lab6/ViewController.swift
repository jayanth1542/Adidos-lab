import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var label1: UILabel!
    @IBOutlet weak var button1: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func getTemperature(_ sender: Any) {

        let session = URLSession.shared

        let weatherURL = URL(string:
        "https://api.openweathermap.org/data/2.5/weather?q=Bengaluru,IN&appid=b82b26ab9d5098418040d0eb36ef7256")!

        print("weatherURL:\n\(weatherURL)")

        let dataTask = session.dataTask(with: weatherURL) {
            (data: Data?, response: URLResponse?, error: Error?) in

            if let error = error {
                print("Error:\n\(error)")
            } else {

                if let data = data {

                    let dataString = String(data: data, encoding: .utf8)
                    print("All weather data:\n\(dataString!)")

                    if let jsonObj = try? JSONSerialization.jsonObject(with: data, options: .allowFragments) as? NSDictionary {

                        if let mainDictionary = jsonObj["main"] as? NSDictionary {

                            if let temperature = mainDictionary["temp"] {

                                DispatchQueue.main.async {
                                    self.label1.text = "Bengaluru Temperature: \(temperature) K"
                                    print("Temperature: \(temperature)")
                                }

                            } else {
                                print("Error: Temperature not found")
                            }

                        }
                    } else {
                        print("Error: Unable to parse JSON")
                    }

                } else {
                    print("Error: No data received")
                }
            }
        }

        dataTask.resume()
    }
}
