//
//  PlayDateSession.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import Foundation
import CoreLocation

struct PlayDateSession: Identifiable, Codable {
    let id: UUID
    var hostID: UUID // User who started the session
    var locationID: UUID? // PlayDateLocation ID
    var customLocationName: String? // If user enters custom location
    var customCoordinate: CoordinateCodable? // Custom location coordinates
    var participantIDs: [UUID] // User IDs of participants
    var friendGroupID: UUID? // Optional associated group
    var startTime: Date
    var endTime: Date?
    var isActive: Bool
    var shareLocation: Bool // Whether location sharing is enabled
    var notes: String?
    
    var duration: TimeInterval? {
        guard let endTime = endTime else { return nil }
        return endTime.timeIntervalSince(startTime)
    }
    
    init(
        id: UUID = UUID(),
        hostID: UUID,
        locationID: UUID? = nil,
        customLocationName: String? = nil,
        customCoordinate: CoordinateCodable? = nil,
        participantIDs: [UUID] = [],
        friendGroupID: UUID? = nil,
        startTime: Date = Date(),
        endTime: Date? = nil,
        isActive: Bool = true,
        shareLocation: Bool = false,
        notes: String? = nil
    ) {
        self.id = id
        self.hostID = hostID
        self.locationID = locationID
        self.customLocationName = customLocationName
        self.customCoordinate = customCoordinate
        self.participantIDs = participantIDs
        self.friendGroupID = friendGroupID
        self.startTime = startTime
        self.endTime = endTime
        self.isActive = isActive
        self.shareLocation = shareLocation
        self.notes = notes
    }
}

// Helper struct to make CLLocationCoordinate2D Codable
struct CoordinateCodable: Codable {
    let latitude: Double
    let longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    init(coordinate: CLLocationCoordinate2D) {
        self.latitude = coordinate.latitude
        self.longitude = coordinate.longitude
    }
}
