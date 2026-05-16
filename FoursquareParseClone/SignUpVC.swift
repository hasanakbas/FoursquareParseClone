//
//  ViewController.swift
//  FoursquareParseClone
//
//  Created by Hasan Akbaş on 16.07.2025.
//

import UIKit
import Parse




class SignUpVC: UIViewController {
    
    @IBOutlet weak var userNameText: UITextField!
    @IBOutlet weak var passwordText: UITextField!
    
    @IBOutlet weak var sigInButton: UIButton!
    @IBOutlet weak var signUpButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
//        let parseObject = PFObject(className: "Fruits")
//        parseObject["name"] = "Banana"
//        parseObject["calories"] = 150
//        
//        parseObject.saveInBackground { success, error in
//            if error != nil {
//                print(error?.localizedDescription ?? "error")
//            } else {
//                print("saved succesfully")
//            }
//        }
        
//        let query = PFQuery(className: "Fruits")
////        query.whereKey("name", equalTo: "Apple")
//        query.whereKey("calories", greaterThan: 120)
//        query.findObjectsInBackground { objects, error in
//            if error != nil {
//                print(error?.localizedDescription ?? "Error")
//            } else  {
//                print(objects)
//            }
//
//        }
        
    }

    @IBAction func signInButtonClicked(_ sender: Any) {
        
        if userNameText.text != "" && passwordText.text != "" {
            
            PFUser.logInWithUsername(inBackground: userNameText.text!, password: passwordText.text!) { user, error in
                if error != nil {
                    self.makeAlert(titleInput: "Error!", message: error?.localizedDescription ?? "error")
                } else {
                    self.performSegue(withIdentifier: "toPlacesVC", sender: nil)
                    print("welcome")
                    print(user?.username)
                }
            }
        }
    }
    @IBAction func signUpButtonClicked(_ sender: Any) {
        
        if userNameText.text != "" && passwordText.text != "" {
            
            let user = PFUser()
            user.username = userNameText.text!
            user.password = passwordText.text!
            
            user.signUpInBackground { success, error in
                if error != nil {
                    self.makeAlert(titleInput: "Error", message: error?.localizedDescription ?? "Error!")
                } else {
                    
                    print("OK!")
                }
            }
        } else {
            makeAlert(titleInput: "Error", message: "Username / Password??")
        }
    }
    
    func makeAlert(titleInput: String, message: String) {
        
        let alertController = UIAlertController(title: titleInput, message: message, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK!", style: UIAlertAction.Style.cancel)
        alertController.addAction(okButton)
        
        self.present(alertController, animated: true)
    }
}

