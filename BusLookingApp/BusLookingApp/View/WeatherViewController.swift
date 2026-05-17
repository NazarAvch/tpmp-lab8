

import UIKit

class WeatherViewController: UIViewController {

    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var tempLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    var cityName: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cityLabel.text = cityName
        fetchWeather()
    }
    
    func fetchWeather() {
        guard let city = cityName else { return }
        let apiKey = "YOUR_API_KEY"
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(apiKey)&units=metric&lang=en"
        
        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                do {
                    if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                       let main = json["main"] as? [String: Any],
                       let temp = main["temp"] as? Double,
                       let weather = (json["weather"] as? [[String: Any]])?.first,
                       let desc = weather["description"] as? String {
                        DispatchQueue.main.async {
                            self.tempLabel.text = "\(Int(temp)) C"
                            self.descriptionLabel.text = desc.capitalized
                        }
                    }
                } catch {
                    print("JSON error:", error)
                }
            }
        }.resume()
    }
}


