//
//  DriveData.swift
//  FinalProject
//
//  Created by Neha Eloore on 12/10/25.
//

import Foundation
import MapKit

class DriveData: ObservableObject {
    @Published var totalMiles: Int = 0          // in tenths
    @Published var driveDays: Int = 0
    
    @Published var lastRideMiles: Int = 0       // in tenths
    @Published var lastRideRole: String = ""
    @Published var lastRideDay: String = ""     // "Today", etc.
    
    @Published var trips: [Trip] = Trip.sampleTrips {
        didSet {
            recalcTotals()
        }
    }
    
    // All starred locations that can be reused when adding rides
    @Published var starredLocations: [Destination] = []
        
    
    init() {
            recalcTotals()
        }
    
    // Most recent trips first
    var sortedTrips: [Trip] {
        trips.sorted { $0.date > $1.date }
    }
    
    func recalcTotals() {
            // Total miles from all trips (still stored in tenths)
            totalMiles = trips.reduce(0) { $0 + $1.milesTenths }
            recalcDriveDays()
    }
    
    // Recalculate unique days driven from trips
    func recalcDriveDays() {
        let calendar = Calendar.current
        let uniqueDays = Set(trips.map { calendar.startOfDay(for: $0.date) })
        driveDays = uniqueDays.count
    }
    
    // Add a starred location, avoiding duplicates by address
    func addStarredLocation(_ destination: Destination) {
        if !starredLocations.contains(where: { $0.address == destination.address }) {
            var starred = destination
            starred.isStarred = true
            starredLocations.append(starred)
        }
    }
}
