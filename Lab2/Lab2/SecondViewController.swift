import UIKit

class SecondViewController: UIViewController {

    @IBOutlet var label1: UILabel!
    @IBOutlet var imageView1: UIImageView!

    var getname: String = ""
    var getImage: UIImage?

    override func viewDidLoad() {
        super.viewDidLoad()

        label1.text = getname
        imageView1.image = getImage
    }
}
