
import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    
    
    
    var destinations: [Destination] = [
        Destination(name: "Paris", country: "France",
                    description: "City of love.", imageName: "paris"),
        Destination(name: "Tokyo", country: "Japan",
                    description: "Land of the rising sun.", imageName: "tokyo"),
        Destination(name: "New York", country: "USA",
                    description: "City of skyscrapers.", imageName: "newyork"),
        Destination(name: "Sydney", country: "Australia",
                    description: "City on the edge of the ocean.", imageName: "sydney"),
        Destination(name:"Rome", country: "Italy", description: "Historic capital", imageName: "rome"),
        Destination(name:"Berlin", country: "Germany", description: "Capital of the free world", imageName: "berlin"),
        Destination(name:"London", country: "United Kingdom", description: "Capital of the United Kingdom", imageName: "london"),
        Destination(name:"Dubai", country: "United Arab Emirates", description: "The world's largest emirate", imageName: "dubai"),
        Destination(name:"Edinburgh", country: "United Kingdom", description: "Historic capital", imageName: "edinburgh"),
        Destination(name:"Bangkok", country: "Thailand", description: "Cultural and financial hub", imageName: "bangkok")
    ]
    
    override func viewDidLoad(){
        super .viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return destinations.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        let destination = destinations[indexPath.row]
        cell.textLabel?.text = destination.name
        cell.detailTextLabel?.text = destination.country
        
        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetail" {
            if let indexPath = tableView.indexPathForSelectedRow {
                let selectedDestination = destinations[indexPath.row]
                let destinationVC = segue.destination as! SecondViewController; destinationVC.selectedDestination = selectedDestination
            }
        }
        
    }
    
}

