import UIKit

struct Movie {
    let title: String
    let image: UIImage
}

// Data (3 movies)
let movies: [Movie] = [
    Movie(title: "DDLJ", image: UIImage(named: "download") ?? UIImage()),
    Movie(title: "HUMTUM", image: UIImage(named: "humtum") ?? UIImage()),
    Movie(title: "Singham", image: UIImage(named: "singham") ?? UIImage())
]
