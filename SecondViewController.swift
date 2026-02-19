import UIKit

class SecondViewController: UIViewController {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var countryLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    var selectedDestination: Destination?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let destination = selectedDestination{
            nameLabel.text = destination.name
            countryLabel.text = destination.country
            descriptionLabel.text = destination.description
        }
    }
    
}

