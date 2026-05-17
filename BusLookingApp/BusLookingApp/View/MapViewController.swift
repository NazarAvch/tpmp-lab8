

import UIKit
import MapKit
import CoreLocation

class MapViewController: UIViewController {

    @IBOutlet weak var mapView: MKMapView!
    
    let locationManager = CLLocationManager()
    let cities = [
        ("Grodno", 53.6778, 23.8298),
        ("Lida", 53.8888, 25.2996),
        ("Volkovysk", 53.1561, 24.4500)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if CoreDataManager.shared.fetchRoutes().isEmpty {
            CoreDataManager.shared.seedData()
        }
        
        mapView.delegate = self
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()
        
        for city in cities {
            let annotation = MKPointAnnotation()
            annotation.title = city.0
            annotation.coordinate = CLLocationCoordinate2D(latitude: city.1, longitude: city.2)
            mapView.addAnnotation(annotation)
        }
    }
}

extension MapViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
        guard let city = view.annotation?.title else { return }
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let routesVC = storyboard.instantiateViewController(withIdentifier: "RoutesViewController") as? RoutesViewController {
            routesVC.selectedCity = city
            navigationController?.pushViewController(routesVC, animated: true)
        }
    }
}

extension MapViewController: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        let region = MKCoordinateRegion(center: location.coordinate, latitudinalMeters: 100000, longitudinalMeters: 100000)
        mapView.setRegion(region, animated: true)
        locationManager.stopUpdatingLocation()
    }
}


