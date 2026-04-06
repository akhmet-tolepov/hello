import UIKit

class DetailViewController: UIViewController {
    @IBOutlet weak var hotelImage: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    
    var selectedHotel: Hotel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let hotel = selectedHotel {
            nameLabel.text = hotel.name
            addressLabel.text = hotel.address
            hotelImage.image = UIImage(named: hotel.imageName)
        }
    }
    
    // This passes the hotel data to the Map Screen
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showMap" {
            // 'ViewController' is the name of your 3rd screen's class
            if let mapVC = segue.destination as? ViewController {
                mapVC.selectedHotel = self.selectedHotel
            }
        }
    }
    @IBAction func mapButtonTapped(_ sender: Any) {
        // This tells Xcode: "Run the arrow named showMap"
        performSegue(withIdentifier: "showMap", sender: nil)
    }
}
