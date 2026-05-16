//
//  FriendGroup.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import Foundation

struct FriendGroup: Identifiable, Codable {
    let id: UUID
    var name: String
    var emoji: String? // Fun emoji for the group
    var memberIDs: [UUID] // User IDs
    var createdBy: UUID // User ID of creator
    var createdAt: Date
    var color: String? // Hex color for the group
    
    init(
        id: UUID = UUID(),
        name: String,
        emoji: String? = "👶",
        memberIDs: [UUID] = [],
        createdBy: UUID,
        createdAt: Date = Date(),
        color: String? = nil
    ) {
        self.id = id
        self.name = name
        self.emoji = emoji
        self.memberIDs = memberIDs
        self.createdBy = createdBy
        self.createdAt = createdAt
        self.color = color
    }
}
