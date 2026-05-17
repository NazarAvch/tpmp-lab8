

import UIKit

class RoutesViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    var selectedCity: String?
    var routes: [Route] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = selectedCity
        routes = CoreDataManager.shared.fetchRoutes(for: selectedCity ?? "")
        tableView.dataSource = self
    }
    
    @IBAction func showWeatherTapped(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let weatherVC = storyboard.instantiateViewController(withIdentifier: "WeatherViewController") as? WeatherViewController {
            weatherVC.cityName = selectedCity
            navigationController?.pushViewController(weatherVC, animated: true)
        }
    }
}

extension RoutesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return routes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RouteCell", for: indexPath)
        let route = routes[indexPath.row]
        cell.textLabel?.text = "Bus No. \(route.busNumber ?? "")"
        cell.detailTextLabel?.text = "Price: \(route.price) | Seats: \(route.freeSeats)"
        return cell
    }
}


