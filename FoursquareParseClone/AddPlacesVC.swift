//
//  AddPlacesVC.swift
//  FoursquareParseClone
//
//  Created by Hasan Akbaş on 17.07.2025.
//

import UIKit
import PhotosUI

class AddPlacesVC: UIViewController, PHPickerViewControllerDelegate {

    @IBOutlet weak var placeNameText: UITextField!
    @IBOutlet weak var placeTypeText: UITextField!
    @IBOutlet weak var placeAtmosphereText: UITextField!
    @IBOutlet weak var imageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()

        imageView.isUserInteractionEnabled = true
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(pickImage))
        imageView.addGestureRecognizer(gestureRecognizer)
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        view.addGestureRecognizer(tapGestureRecognizer)
    }
    @objc func hideKeyboard() {
        view.endEditing(true)
    }
    
    @IBAction func nextButtonClicked(_ sender: Any) {
        self.performSegue(withIdentifier: "toMapVC", sender: nil)
        
        let placeModel = PlaceModel.sharedInstance
        
        if let chosenImage = self.imageView.image {
            placeModel.placeName = placeNameText.text!
            placeModel.placetype = placeTypeText.text!
            placeModel.placeAtmosphere = placeAtmosphereText.text!
            placeModel.placeImage = chosenImage
        }
    }
    @objc func pickImage() {
        var config = PHPickerConfiguration()
        config.selectionLimit = 1
        config.filter = .images
        
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        present(picker, animated: true)
        
    }
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)
        
        guard let result = results.first else { return }
        
        if result.itemProvider.canLoadObject(ofClass: UIImage.self) {
            result.itemProvider.loadObject(ofClass: UIImage.self) { image, error in
                if let selectedImage = image as? UIImage {
                    DispatchQueue.main.async {
                        self.imageView.image = selectedImage
                    }
                }
            }
        }
    }

}
