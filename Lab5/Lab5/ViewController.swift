import UIKit

class ViewController: UIViewController,
                      UIImagePickerControllerDelegate,
                      UINavigationControllerDelegate {

    @IBOutlet weak var imgView: UIImageView!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func addImagePress(_ sender: Any) {

        let ac = UIAlertController(title: "Select Image",
                                   message: "Select image from Camera or Gallery",
                                   preferredStyle: .actionSheet)

        let cameraBtn = UIAlertAction(title: "Camera", style: .default) { [weak self] (_) in
            self?.showImagePicker(selectedSource: .camera)
        }

        let libraryBtn = UIAlertAction(title: "Library", style: .default) { [weak self] (_) in
            self?.showImagePicker(selectedSource: .photoLibrary)
        }

        let cancelBtn = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)

        ac.addAction(cameraBtn)
        ac.addAction(libraryBtn)
        ac.addAction(cancelBtn)

        self.present(ac, animated: true, completion: nil)
    }

    func showImagePicker(selectedSource: UIImagePickerController.SourceType) {

        guard UIImagePickerController.isSourceTypeAvailable(selectedSource) else {
            print("Selected Source type is not available")
            return
        }

        let imagePickerController = UIImagePickerController()
        imagePickerController.delegate = self
        imagePickerController.sourceType = selectedSource
        imagePickerController.allowsEditing = false

        self.present(imagePickerController, animated: true, completion: nil)
    }

    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

        if let selectedImage = info[.originalImage] as? UIImage {
            imgView.image = selectedImage
        } else {
            print("Image not found")
        }

        picker.dismiss(animated: true, completion: nil)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}
