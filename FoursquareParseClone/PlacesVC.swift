//
//  PlacesVC.swift
//  FoursquareParseClone
//
//  Created by Hasan Akbaş on 16.07.2025.
//

import UIKit
import Parse
import MapKit
import CoreLocation

class PlacesVC: UIViewController, UITableViewDataSource,UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    
    var placeIdArray = [String]()
    var placeNameArray = [String]()
    var selectedId = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationController?.navigationBar.topItem?.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.add, target: self, action: #selector(addButtonClicked))
        
        navigationController?.navigationBar.topItem?.leftBarButtonItem = UIBarButtonItem(title: "Log out", style: UIBarButtonItem.Style.plain, target: self, action: #selector(logOutClicked))
    
        tableView.delegate = self
        tableView.dataSource = self
        
        getDataFromParse()
        
    }
    
    func getDataFromParse() {
        let query = PFQuery(className: "Places")
        query.findObjectsInBackground { objects, error in
            if error != nil {
                self.makeAlert(titleInput: "Error!", messageInput: error?.localizedDescription ?? "error!")
                
            } else {
                
                if objects != nil {
                    
                    self.placeIdArray.removeAll(keepingCapacity: false)
                    self.placeNameArray.removeAll(keepingCapacity: false)
                    
                    for object in objects! {
                    
                        if let placeName = object.object(forKey: "name") as? String {
                            if let placeId = object.objectId  {
                                self.placeIdArray.append(placeId)
                                self.placeNameArray.append(placeName)
                            }
                        }
                    }
                    self.tableView.reloadData()
                    
                }
            }
        }
        
    }
    
    
    @objc func addButtonClicked() {
        self.performSegue(withIdentifier: "toAddVC", sender: nil)
    }
    @objc func logOutClicked() {
        
        PFUser.logOutInBackground { error in
            
            if error != nil {
                self.makeAlert(titleInput: "Error", messageInput: error?.localizedDescription ?? "error")
                
            } else {
                self.performSegue(withIdentifier: "toSignUpVC", sender: nil)
            }
        }
        
    }
    func makeAlert(titleInput: String, messageInput: String) {
        let alertController = UIAlertController(title: titleInput   , message: messageInput, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.cancel)
        alertController.addAction(okButton)
        self.present(alertController, animated: true)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return placeNameArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        cell.textLabel?.text = placeNameArray[indexPath.row]
        cell.selectionStyle = .none
        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailsVC" {
            let destinationVC = segue.destination as! DetailsVC
               
            destinationVC.chosenId = self.selectedId
           
        }
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.selectedId = self.placeIdArray[indexPath.row]
        self.performSegue(withIdentifier: "toDetailsVC", sender: nil)
    }
    
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        
        let query = PFQuery(className: "Places")
        if editingStyle == .delete {
            query.getObjectInBackground(withId: selectedId) { object, error in
                if error != nil {
                    print("an error accured during the getting object")
                } else {
                    object?.deleteInBackground { success, error in
                        if error != nil {
                            print(error?.localizedDescription ?? "unknown error")
                        } else {
                            print("deleted: \(success)")
                            
                            
                            self.getDataFromParse()
                            self.tableView.reloadData()
                            
                        }
                    }
                }
            }
        }

    }
}
