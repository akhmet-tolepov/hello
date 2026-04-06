import UIKit
import MapKit

class ViewController: UIViewController, CLLocationManagerDelegate, MKMapViewDelegate {
    
    @IBOutlet weak var mapview: MKMapView!
    @IBOutlet weak var distanceLabel: UILabel!
    
    let locationManager = CLLocationManager()
    var userLocation = CLLocation()
    var selectedHotel: Hotel?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        mapview.delegate = self
        
        // 1. Check if a hotel was actually passed from the previous screen
        if let hotel = selectedHotel {
            
            // 2. Use the REAL coordinates from the hotel object
            let hotelLocation = CLLocationCoordinate2D(latitude: hotel.latitude, longitude: hotel.longitude)
            
            // 3. Create the Pin with the Hotel's name
            let annotation = MKPointAnnotation()
            annotation.coordinate = hotelLocation
            annotation.title = hotel.name
            mapview.addAnnotation(annotation)
            
            // 4. Zoom the map to that specific hotel
            let region = MKCoordinateRegion(center: hotelLocation, latitudinalMeters: 1000, longitudinalMeters: 1000)
            mapview.setRegion(region, animated: true)
            
            print("Successfully loaded: \(hotel.name)")
        } else {
            print("Error: No hotel data was passed to the Map screen!")
        }
    }
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.first {
            userLocation = location
        }
    }

    // Draw the red line
    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        let renderer = MKPolylineRenderer(overlay: overlay)
        renderer.strokeColor = .red
        renderer.lineWidth = 4.0
        return renderer
    }

    // When user taps the pin, show the route
    func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
        guard let destCoordinate = view.annotation?.coordinate else { return }
        
        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: userLocation.coordinate))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: destCoordinate))
        request.transportType = .automobile

        let directions = MKDirections(request: request)
        directions.calculate { response, error in
            guard let route = response?.routes.first else { return }
            
            self.mapview.removeOverlays(self.mapview.overlays)
            self.mapview.addOverlay(route.polyline)
            self.mapview.setVisibleMapRect(route.polyline.boundingMapRect, edgePadding: UIEdgeInsets(top: 50, left: 50, bottom: 50, right: 50), animated: true)
            
            let km = route.distance / 1000
            self.distanceLabel.text = String(format: "Distance: %.2f km", km)
        }
    }
}
