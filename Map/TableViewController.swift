import UIKit

class TableViewController: UITableViewController {
    
    let hotels = [
        Hotel(name: "Juniper Hotel", address: "10050 S De Anza Blvd, Cupertino, CA 95014", imageName: "1", latitude: 37.3249, longitude: -122.0331),
        Hotel(name: "Silicon Valley Airbnb", address: "Nearby Apple Park", imageName: "2", latitude: 37.3347, longitude: -122.0089),
        Hotel(name: "Residence Inn", address: "19429 Stevens Creek Blvd, Cupertino, CA 95014", imageName: "3", latitude: 37.3235, longitude: -122.0098)
    ]

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return hotels.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // This version will NOT crash if the identifier is wrong, it will just show an empty cell
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell") ?? UITableViewCell(style: .subtitle, reuseIdentifier: "cell")
        
        let hotel = hotels[indexPath.row]
        cell.textLabel?.text = hotel.name
        cell.imageView?.image = UIImage(named: hotel.imageName)
        return cell
    }
    // This passes the hotel data to the Detail Screen
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let indexPath = tableView.indexPathForSelectedRow {
            let destination = segue.destination as! DetailViewController
            destination.selectedHotel = hotels[indexPath.row]
        }
    }
}
