import UIKit
import MapKit
import CoreLocation

class ViewController: UIViewController, MKMapViewDelegate, CLLocationManagerDelegate {

    // MARK: - Outlets
    @IBOutlet weak var mapView1: MKMapView!
    @IBOutlet weak var segment1: UISegmentedControl!
    @IBOutlet weak var currentLocationButton: UIButton!
    
    // MARK: - Location Manager
    let locationManager = CLLocationManager()
    
    // MARK: - View Load
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Displaying Maps"
        
        mapView1.delegate = self
        
        // Request permission
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
    }
    
    // MARK: - Current Location Button
    @IBAction func click2(_ sender: Any) {
        
        if CLLocationManager.locationServicesEnabled() {
            locationManager.desiredAccuracy = kCLLocationAccuracyBest
            locationManager.startUpdatingLocation()
        }
        
        mapView1.mapType = .standard
        mapView1.isZoomEnabled = true
        mapView1.isScrollEnabled = true
        mapView1.showsUserLocation = true
    }
    
    // MARK: - Location Delegate Method
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        guard let location = locations.last else { return }
        
        let latitude = location.coordinate.latitude
        let longitude = location.coordinate.longitude
        
        print("Latitude: \(latitude), Longitude: \(longitude)")
        
        let center = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        
        let span = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        let region = MKCoordinateRegion(center: center, span: span)
        
        mapView1.setRegion(region, animated: true)
        
        // Add annotation (pin)
        let annotation = MKPointAnnotation()
        annotation.coordinate = center
        annotation.title = "Current Location"
        annotation.subtitle = "You are here!"
        
        mapView1.addAnnotation(annotation)
        
        // Stop updating to save battery
        locationManager.stopUpdatingLocation()
    }
    
    // MARK: - Segmented Control (Map Types)
    @IBAction func segment1Click(_ sender: Any) {
        
        switch segment1.selectedSegmentIndex {
        case 0:
            mapView1.mapType = .standard
        case 1:
            mapView1.mapType = .satellite
        case 2:
            mapView1.mapType = .hybrid
        default:
            break
        }
    }
}
