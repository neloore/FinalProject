//
//  NewRideView.swift
//  FinalProject
//
//  Created by Neha Eloore on 11/19/25.
//

import SwiftUI
import MapKit

struct NewRideView: View {
    @EnvironmentObject var driveData: DriveData
    
    @State private var milesTenths = 0
    @State private var selectedDay = "Today"
    @State private var selectedRole = "Driver"
    
    @State private var showError = false
    @State private var errorMessage = "Please select at least 0.1 miles."
    @State private var showSavedMessage = false
    
    @State private var startAddressText = ""
    @State private var destinationText = ""
    
    @State private var selectedStartPlace: Destination?
    @State private var selectedEndPlace: Destination?
    
    @State private var starStart = false
    @State private var starEnd = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    
                    Text("Add a Ride")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                        .padding(.top, 20)
                    
                    // Miles
                    VStack(spacing: 12) {
                        Text("Miles")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        HStack(spacing: 20) {
                            Button("-") {
                                if milesTenths > 0 {
                                    milesTenths -= 1
                                }
                            }
                            .font(.title)
                            .frame(width: 44, height: 44)
                            .background(Color.white.opacity(0.15))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                            
                            let milesValue = Double(milesTenths) / 10.0
                            Text("\(milesValue, specifier: "%.1f") mi")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                            
                            Button("+") {
                                milesTenths += 1
                            }
                            .font(.title)
                            .frame(width: 44, height: 44)
                            .background(Color.white.opacity(0.15))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Day selection
                    VStack(spacing: 12) {
                        Text("When was this ride?")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        HStack(spacing: 12) {
                            dayButton(label: "Today")
                            dayButton(label: "Yesterday")
                            dayButton(label: "2 days ago")
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Start location
                    VStack(spacing: 12) {
                        Text("Where did you leave from?")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        TextField("Enter starting address", text: $startAddressText)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                        
                        if !driveData.starredLocations.isEmpty {
                            Menu {
                                ForEach(driveData.starredLocations, id: \.id) { place in
                                    Button(place.name) {
                                        selectedStartPlace = place
                                        startAddressText = place.address
                                    }
                                }
                            } label: {
                                HStack {
                                    Image(systemName: "star.circle")
                                    Text(selectedStartPlace == nil ?
                                         "Use saved start location" :
                                            "Using: \(selectedStartPlace!.name)")
                                    Spacer()
                                }
                                .font(.subheadline)
                                .padding(8)
                                .background(Color.white.opacity(0.08))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                            }
                        }
                        
                        Toggle("Star this starting location", isOn: $starStart)
                            .toggleStyle(SwitchToggleStyle(tint: .yellow))
                            .foregroundColor(.white)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Destination
                    VStack(spacing: 12) {
                        Text("Where did you go?")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        TextField("Enter destination (address or place)", text: $destinationText)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                        
                        if !driveData.starredLocations.isEmpty {
                            Menu {
                                ForEach(driveData.starredLocations, id: \.id) { place in
                                    Button(place.name) {
                                        selectedEndPlace = place
                                        destinationText = place.address
                                    }
                                }
                            } label: {
                                HStack {
                                    Image(systemName: "star.circle")
                                    Text(selectedEndPlace == nil ?
                                         "Use saved destination" :
                                            "Using: \(selectedEndPlace!.name)")
                                    Spacer()
                                }
                                .font(.subheadline)
                                .padding(8)
                                .background(Color.white.opacity(0.08))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                            }
                        }
                        
                        Toggle("Star this destination", isOn: $starEnd)
                            .toggleStyle(SwitchToggleStyle(tint: .yellow))
                            .foregroundColor(.white)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Role
                    VStack(spacing: 12) {
                        Text("Were you a driver or passenger?")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        HStack(spacing: 12) {
                            roleButton(label: "Driver")
                            roleButton(label: "Passenger")
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    if showError {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.footnote)
                    }
                    
                    if showSavedMessage {
                        Text("Ride saved!")
                            .foregroundColor(.green)
                            .font(.footnote)
                    }
                    
                    Button("Save ride") {
                        saveRide()
                    }
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(30)
                    .padding(.horizontal)
                    
                    Text("Drive Buddy")
                        .font(.title3)
                        .foregroundColor(.white)
                    
                    Spacer()
                }
            }
            
        }
    }
    
    private func dayButton(label: String) -> some View {
        Button(action: { selectedDay = label }) {
            Text(label)
                .foregroundColor(selectedDay == label ? .black : .white)
                .padding(.vertical, 8)
                .padding(.horizontal, 12)
                .background(
                    selectedDay == label ? Color.yellow : Color.white.opacity(0.15)
                )
                .cornerRadius(12)
        }
    }
    
    private func roleButton(label: String) -> some View {
        Button(action: { selectedRole = label }) {
            Text(label)
                .foregroundColor(selectedRole == label ? .black : .white)
                .padding(.vertical, 8)
                .padding(.horizontal, 12)
                .background(
                    selectedRole == label ? Color.yellow : Color.white.opacity(0.15)
                )
                .cornerRadius(12)
        }
    }
    
    // MARK: - Logic
    
    private func saveRide() {
        showError = false
        showSavedMessage = false
        
        guard milesTenths > 0 else {
            errorMessage = "Please select at least 0.1 miles."
            showError = true
            return
        }
        
        let date = dateFromSelection(selectedDay)
        
        let start = startAddressText.trimmingCharacters(in: .whitespacesAndNewlines)
        let end = destinationText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !start.isEmpty, !end.isEmpty else {
            errorMessage = "Please fill in both start and destination."
            showError = true
            return
        }
        
        let geocoder = CLGeocoder()
        
        func handleWithCoordinates(startCoord: CLLocationCoordinate2D,
                                   endCoord: CLLocationCoordinate2D) {
            
            let destinationName = selectedEndPlace?.name ?? end
            var destination = Destination(
                name: destinationName,
                address: end,
                coordinate: endCoord,
                isStarred: starEnd,
                lastVisited: date
            )
            
            let route = [startCoord, endCoord]
            
            let trip = Trip(
                date: date,
                milesTenths: milesTenths,
                role: selectedRole,
                startAddress: start,
                startCoordinates: startCoord,
                destination: destination,
                routeCoordinates: route
            )
            
            DispatchQueue.main.async {
                driveData.trips.append(trip)
                driveData.totalMiles += milesTenths
                driveData.recalcDriveDays()
                
                driveData.lastRideMiles = milesTenths
                driveData.lastRideRole = selectedRole
                driveData.lastRideDay = selectedDay
                
                if starEnd {
                    driveData.addStarredLocation(destination)
                }
                
                if starStart {
                    let startName = selectedStartPlace?.name ?? start
                    let startDest = Destination(
                        name: startName,
                        address: start,
                        coordinate: startCoord,
                        isStarred: true,
                        lastVisited: date
                    )
                    driveData.addStarredLocation(startDest)
                }
                
                milesTenths = 0
                startAddressText = ""
                destinationText = ""
                selectedStartPlace = nil
                selectedEndPlace = nil
                starStart = false
                starEnd = false
                showSavedMessage = true
            }
        }
        
        // If both chosen from starred list, we already have coords
        if let startPlace = selectedStartPlace, let endPlace = selectedEndPlace {
            handleWithCoordinates(startCoord: startPlace.coordinate,
                                  endCoord: endPlace.coordinate)
            return
        }
        
        let defaultCoord = CLLocationCoordinate2D(latitude: 33.9496, longitude: -83.3743)
        
        geocoder.geocodeAddressString(start) { startResults, _ in
            let startCoord = self.selectedStartPlace?.coordinate ??
                startResults?.first?.location?.coordinate ??
                defaultCoord
            
            geocoder.geocodeAddressString(end) { endResults, _ in
                let endCoord = self.selectedEndPlace?.coordinate ??
                    endResults?.first?.location?.coordinate ??
                    defaultCoord
                
                handleWithCoordinates(startCoord: startCoord, endCoord: endCoord)
            }
        }
    }
}

private func dateFromSelection(_ label: String) -> Date {
    let calendar = Calendar.current
    let now = Date()
    
    switch label {
    case "Today":
        return now
    case "Yesterday":
        return calendar.date(byAdding: .day, value: -1, to: now) ?? now
    case "2 days ago":
        return calendar.date(byAdding: .day, value: -2, to: now) ?? now
    default:
        return now
    }
}

#Preview {
    let data = DriveData()
    return NavigationView {
        NewRideView()
    }
    .environmentObject(data)
}
