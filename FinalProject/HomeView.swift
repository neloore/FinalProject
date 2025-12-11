//
//  HomeView.swift
//  FinalProject
//
//  Created by Neha Eloore on 11/18/25.
//

import SwiftUI


struct HomeView: View {
    
    @EnvironmentObject var driveData: DriveData
    
    // I chose to go with a more minimalist, clean look mimicking the classic iPhone UI. Thought this made the most sense for a mobile social-media type of app. For phase 2 I want to add more detail and make it more 'driving themed' (ex. adding dashed lines, driving jokes, road signs throughout the app).
    
    var body: some View {
            ZStack {
                Color.black
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        
                        // Profile header
                        HStack(spacing: 16) {
                            Circle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 64, height: 64)
                                .overlay(
                                    Text("N")
                                        .font(.title2.bold())
                                        .foregroundColor(.white)
                                )
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Neha")
                                    .font(.title2.bold())
                                    .foregroundColor(.white)
                                Text("@drivebuddy")
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                        
                        NavigationLink {
                            NewRideView()
                        } label: {
                            Text("Add a drive")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(30)
                        }
                        .padding(.horizontal)
                        
                        VStack(spacing: 8) {
                            Text("Adding a Trip")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Text("Whenever you go on a drive, track it here. You’ll be able to track how many miles you travel, how many days you drive, and if you were a passenger or the driver for each trip.")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.9))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 24)
                        }
                        
                        Button(action: {
                            
                        }) {
                            HStack {
                                Image(systemName: "person.2.fill")
                                Text("Add your Drive Buddies")
                            }
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.yellow)
                            .foregroundColor(.black)
                            .cornerRadius(30)
                        }
                        .padding(.horizontal)
                        
                        // Summary cards (total + days) --> should update after adding new rides
                        SummaryCards(
                            totalMilesTenths: driveData.totalMiles,
                            driveDays: driveData.driveDays,
                        )
                        .padding(.horizontal)
                        
                      
                        if driveData.lastRideMiles > 0 {
                            let lastMilesValue = Double(driveData.lastRideMiles) / 10.0
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Last Ride")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Text("\(lastMilesValue, specifier: "%.1f") miles • \(driveData.lastRideRole) • \(driveData.lastRideDay)")
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(16)
                            .padding(.horizontal)
                        }
                        
                        
                        VStack(spacing: 12) {
                            NavigationLink {
                                StatsView()
                            } label: {
                                HStack {
                                    Image(systemName: "chart.bar")
                                        .foregroundColor(.white)
                                    Text("View Stats")
                                        .foregroundColor(.white)
                                    Spacer()
                                }
                                .padding()
                                .background(Color.white.opacity(0.12))
                                .cornerRadius(12)
                            }
                            
                            NavigationLink {
                                MapView()
                            } label: {
                                HStack {
                                    Image(systemName: "map")
                                        .foregroundColor(.white)
                                    Text("View Map")
                                        .foregroundColor(.white)
                                    Spacer()
                                }
                                .padding()
                                .background(Color.white.opacity(0.12))
                                .cornerRadius(12)
                            }
                        }
                        .padding(.horizontal)
                        
                        Spacer(minLength: 40)
                    }
                }
            }
            .navigationBarTitle("Drive Buddy", displayMode: .inline)
        }
    }



struct SummaryCards: View {
    var totalMilesTenths: Int
    var driveDays: Int
    
    var body: some View {
        let milesValue = Double(totalMilesTenths) / 10.0
        let milesString = String(format: "%.1f", milesValue)
        
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Drive Summary")
                .font(.headline)
                .foregroundColor(.white)
            
            VStack(spacing: 12) {
                HStack(spacing: 12) {
                    StatCard(
                        title: "Total Miles",
                        value: milesString,
                        subtitle: "Lifetime"
                    )
                    
                    StatCard(
                        title: "Drive Days",
                        value: "\(driveDays)",
                        subtitle: "Unique days"
                    )
                }
                
                HStack(spacing: 12) {
                    StatCard(
                        title: "Trips",
                        value: "\(driveDays)",
                        subtitle: "Saved rides"
                    )
                    
                    StatCard(
                        title: "Friends",
                        value: "0",
                        subtitle: "Drive buddies"
                    )
                }
            }
        }
    }
}


struct StatCard: View {
    var title: String
    var value: String
    var subtitle: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.8))
            Text(value)
                .font(.title2.bold())
                .foregroundColor(.white)
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.white.opacity(0.6))
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
    }
}

// Preview container I added, to make it cleaner to see the struct in preview with preloaded data.
struct HomeViewPreviewContainer: View {
    @State var totalMiles = 123
    @State var driveDays = 4
    
    @State var lastRideMiles = 25
    @State var lastRideRole = "Driver"
    @State var lastRideDay = "Yesterday"
    
    @State var trips: [Trip] = Trip.sampleTrips
    
    var body: some View {
        HomeView()
    }
}

#Preview {
    HomeViewPreviewContainer()
        .environmentObject(DriveData())
}
