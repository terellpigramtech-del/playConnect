//
//  User.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import Foundation

struct User: Identifiable, Codable {
    let id: UUID
    var name: String
    var email: String
    var profileImageURL: String?
    var subscriptionTier: SubscriptionTier
    var friends: [UUID] // Friend user IDs
    var friendGroups: [UUID] // FriendGroup IDs
    var createdAt: Date
    
    init(
        id: UUID = UUID(),
        name: String,
        email: String,
        profileImageURL: String? = nil,
        subscriptionTier: SubscriptionTier = .free,
        friends: [UUID] = [],
        friendGroups: [UUID] = [],
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.email = email
        self.profileImageURL = profileImageURL
        self.subscriptionTier = subscriptionTier
        self.friends = friends
        self.friendGroups = friendGroups
        self.createdAt = createdAt
    }
}

enum SubscriptionTier: String, Codable, CaseIterable {
    case free = "Free"
    case basic = "Basic"
    case premium = "Premium"
    
    var maxFriendGroups: Int {
        switch self {
        case .free: return 2
        case .basic: return 5
        case .premium: return Int.max
        }
    }
    
    var maxActiveSessions: Int {
        switch self {
        case .free: return 1
        case .basic: return 3
        case .premium: return Int.max
        }
    }
    
    var canShareLocation: Bool {
        switch self {
        case .free: return false
        case .basic, .premium: return true
        }
    }
}
