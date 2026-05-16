//
//  LocationsView.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import SwiftUI
import MapKit

struct LocationsView: View {
    @State private var searchText = ""
    @State private var selectedCategory: LocationCategory?
    @State private var showMap = false
    
    // Mock data for now
    @State private var locations: [PlayDateLocation] = [
        PlayDateLocation(
            name: "Sunny Park",
            address: "123 Park Ave, City, ST 12345",
            latitude: 37.7749,
            longitude: -122.4194,
            category: .park,
            rating: 4.5,
            amenities: ["Playground", "Picnic Tables", "Restrooms"]
        ),
        PlayDateLocation(
            name: "Kid's Indoor Playground",
            address: "456 Fun St, City, ST 12345",
            latitude: 37.7849,
            longitude: -122.4094,
            category: .indoorPlayground,
            rating: 4.8,
            isBusinessPartner: true,
            amenities: ["Soft Play", "Cafe", "Party Rooms"],
            ageRange: "0-10 years"
        )
    ]
    
    var filteredLocations: [PlayDateLocation] {
        var filtered = locations
        
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }
        
        if !searchText.isEmpty {
            filtered = filtered.filter { 
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.address.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return filtered
    }
    
    var body: some View {
        EmptyView()
    }
}

struct CategoryFilterButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption)
                Text(title)
                    .font(.subheadline)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(isSelected ? Color.accentColor : Color(.systemGray5))
            .foregroundStyle(isSelected ? .white : .primary)
            .cornerRadius(16)
        }
    }
}

struct LocationRowView: View {
    let location: PlayDateLocation
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: location.category.icon)
                .font(.title2)
                .foregroundStyle(.tint)
                .frame(width: 40, height: 40)
                .background(Color.accentColor.opacity(0.1))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(location.name)
                        .font(.headline)
                    
                    if location.isBusinessPartner {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.caption)
                            .foregroundStyle(.blue)
                    }
                }
                
                Text(location.address)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                
                if let rating = location.rating {
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundStyle(.yellow)
                        Text(String(format: "%.1f", rating))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                
                if !location.amenities.isEmpty {
                    Text(location.amenities.prefix(3).joined(separator: " • "))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    LocationsView()
}
