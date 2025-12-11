//
//  StatsView.swift
//  FinalProject
//
//  Created by Neha Eloore on 11/18/25.
//

// want to work on this for phase 2!

//
//  StatsView.swift
//  FinalProject
//
//  Created by Neha Eloore on 11/18/25.
//

import SwiftUI

struct StatsView: View {
    @EnvironmentObject var driveData: DriveData
    
    // Most recent trips first
    private var sortedTrips: [Trip] {
        driveData.trips.sorted { $0.date > $1.date }
    }
    
    private var driveDaysLast7: Int {
            let calendar = Calendar.current
            guard let sevenDaysAgo = calendar.date(byAdding: .day, value: -6, to: Date()) else {
                return 0
            }
            
            let recentTrips = driveData.trips.filter { $0.date >= sevenDaysAgo }
            
            let uniqueDays = Set(
                recentTrips.map { calendar.startOfDay(for: $0.date) }
            )
            return uniqueDays.count
    }
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Drive days card
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Drive Days")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Text("Last 7 days overview")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                        
                        HStack(spacing: 12) {
                            DayBubbleView(label: "W")
                            DayBubbleView(label: "T")
                            DayBubbleView(label: "F")
                            DayBubbleView(label: "S")
                            DayBubbleView(label: "S")
                            DayBubbleView(label: "M")
                            DayBubbleView(label: "T")
                        }
                        
                        Text("\(driveDaysLast7) Days")
                            .font(.title2.bold())
                            .foregroundColor(.green)
                            .padding(.top, 4)
                    }
                    .padding()
                    .background(Color.white.opacity(0.06))
                    .cornerRadius(20)
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    // Miles card
                    VStack(alignment: .leading, spacing: 8) {
                                            Text("Miles Traveled")
                                                .font(.headline)
                                                .foregroundColor(.white)
                                            
                                            let milesValue = Double(driveData.totalMiles) / 10.0
                                            Text(String(format: "%.1f total miles so far.", milesValue))
                                                .font(.subheadline)
                                                .foregroundColor(.white.opacity(0.8))
                                        }
                                        .padding()
                                        .background(Color.white.opacity(0.06))
                                        .cornerRadius(20)
                                        .padding(.horizontal)
                                        
                                        // Past rides list
                                        if !sortedTrips.isEmpty {
                                            VStack(alignment: .leading, spacing: 12) {
                                                Text("Past Rides")
                                                    .font(.headline)
                                                    .foregroundColor(.white)
                                                    .padding(.horizontal)
                                                
                                                ForEach(sortedTrips) { trip in
                                                    TripCardView(trip: trip)
                                                        .padding(.horizontal)
                                                }
                                            }
                                        } else {
                                            Text("No rides logged yet. Add your first drive to see stats here!")
                                                .font(.subheadline)
                                                .foregroundColor(.white.opacity(0.7))
                                                .padding()
                                                .padding(.horizontal)
                                        }
                                        
                                        Spacer(minLength: 40)
                                    }
                                }
                            }
                            .navigationBarTitle("Mindful Miles", displayMode: .inline)
                        }
                    }

// MARK: - DayBubbleView

struct DayBubbleView: View {
    var label: String
    
    var body: some View {
        VStack(spacing: 6) {
            Text(label)
                .font(.caption2)
                .foregroundColor(.white.opacity(0.8))
            
            Circle()
                .strokeBorder(Color.white.opacity(0.4), lineWidth: 1)
                .background(Circle().fill(Color.clear))
                .frame(width: 32, height: 32)
                .overlay(
                    Text("?")
                        .font(.caption2.bold())
                        .foregroundColor(.white.opacity(0.7))
                )
        }
    }
}

// MARK: - TripCardView: single ride box

struct TripCardView: View {
    var trip: Trip
    
    private var milesString: String {
        let miles = Double(trip.milesTenths) / 10.0
        return String(format: "%.1f mi", miles)
    }
    
    private var dateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: trip.date)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(dateString)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
                Spacer()
                Text(trip.role)
                    .font(.subheadline.bold())
                    .foregroundColor(.yellow)
            }
            
            Text("\(milesString) • \(trip.startAddress) → \(trip.destination.name)")
                .font(.subheadline)
                .foregroundColor(.white)
                .lineLimit(2)
            
            Text(trip.destination.address)
                .font(.caption)
                .foregroundColor(.white.opacity(0.6))
                .lineLimit(2)
        }
        .padding()
        .background(Color.white.opacity(0.06))
        .cornerRadius(16)
    }
}

// MARK: - Preview

#Preview {
    let data = DriveData()
    // Optional: tweak sample data for preview
    data.trips = Trip.sampleTrips
    data.totalMiles = data.trips.reduce(0) { $0 + $1.milesTenths }
    data.recalcDriveDays()
    
    return NavigationView {
        StatsView()
    }
    .environmentObject(data)
}
