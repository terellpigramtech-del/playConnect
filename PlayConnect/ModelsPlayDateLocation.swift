//
//  PlayDateLocation.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import Foundation
import CoreLocation

struct PlayDateLocation: Identifiable, Codable {
    let id: UUID
    var name: String
    var address: String
    var latitude: Double
    var longitude: Double
    var category: LocationCategory
    var rating: Double?
    var isBusinessPartner: Bool // For businesses that signed up
    var amenities: [String]
    var ageRange: String? // e.g., "0-5 years", "6-12 years"
    var photos: [String] // URLs to photos
    var contactInfo: ContactInfo?
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    init(
        id: UUID = UUID(),
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        category: LocationCategory,
        rating: Double? = nil,
        isBusinessPartner: Bool = false,
        amenities: [String] = [],
        ageRange: String? = nil,
        photos: [String] = [],
        contactInfo: ContactInfo? = nil
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.category = category
        self.rating = rating
        self.isBusinessPartner = isBusinessPartner
        self.amenities = amenities
        self.ageRange = ageRange
        self.photos = photos
        self.contactInfo = contactInfo
    }
}

enum LocationCategory: String, Codable, CaseIterable {
    case park = "Park"
    case playground = "Playground"
    case indoorPlayground = "Indoor Playground"
    case museum = "Museum"
    case library = "Library"
    case cafe = "Cafe"
    case restaurant = "Restaurant"
    case mall = "Mall"
    case beach = "Beach"
    case zoo = "Zoo"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .park: return "tree.fill"
        case .playground: return "figure.play"
        case .indoorPlayground: return "house.fill"
        case .museum: return "building.columns.fill"
        case .library: return "book.fill"
        case .cafe: return "cup.and.saucer.fill"
        case .restaurant: return "fork.knife"
        case .mall: return "cart.fill"
        case .beach: return "beach.umbrella.fill"
        case .zoo: return "pawprint.fill"
        case .other: return "mappin.circle.fill"
        }
    }
}

struct ContactInfo: Codable {
    var phone: String?
    var website: String?
    var email: String?
}
