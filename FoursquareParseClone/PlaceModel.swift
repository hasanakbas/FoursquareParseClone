//
//  PlaceModel.swift
//  FoursquareParseClone
//
//  Created by Hasan Akbaş on 17.07.2025.
//

import Foundation
import UIKit

class PlaceModel {
    
    static let sharedInstance = PlaceModel()
    
    var placeName = ""
    var placetype = ""
    var placeAtmosphere = ""
    var placeImage = UIImage()
    
    var placeLatitude = ""
    var placeLongitude = ""
    
    private init() {}
    
}
