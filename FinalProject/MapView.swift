//
//  MapView.swift
//  FinalProject
//
//  Created by Neha Eloore on 11/17/25.
//

// want to work on this for phase 2!

import SwiftUI
import MapKit //phase 2 --> added the MapKit
// MARK: - Models
// model for a place the user goes to
struct Destination: Identifiable {
    let id = UUID()
    var name: String
    var address: String
    var coordinate: CLLocationCoordinate2D // Use of AI --> to find right variables to create pins and trip paths
    var isStarred: Bool // Use of AI --> to find right variables to create pins and trip paths
    var lastVisited: Date // using for recency - when the user last went there
}

// model for a single drive
struct Trip: Identifiable {
    let id = UUID()
    var date: Date
    var milesTenths: Int
    var role: String
    
    var startAddress: String
    var startCoordinates: CLLocationCoordinate2D
    
    var destination: Destination
    var routeCoordinates: [CLLocationCoordinate2D] // Use of AI --> to find right variables to create pins and trip paths -- list of coordinates to trace the road the user drove
    
}

// sample data for the models - mainly for Preview purpose
extension Trip { // Use of external research + AI --> found an extension to be the easiest way to add a new function to this view while keeping the struct
    
    static var sampleTrips: [Trip] {
        // Use of external resources + AI --> recommended using let over var for this part when having functionality issues during testing. Also used for creating today, yesterday, and twoDaysAgo for cleaner tracking.
        let now = Date()
        let calendar = Calendar.current
        
        let today = now
        let yesterday = calendar.date(byAdding: .day, value: -1, to: now)!
        let twoDaysAgo = calendar.date(byAdding: .day, value: -2, to: now)!
        
        // referenced out in-class map assignment when writing this out
        let homeCoord = CLLocationCoordinate2D(latitude: 33.924909, longitude: -83.347613)
        let ugaCoord = CLLocationCoordinate2D(latitude: 33.9496, longitude: -83.3743)
        let downtownCoord = CLLocationCoordinate2D(latitude: 33.9598, longitude: -83.3763)
        let targetCoord = CLLocationCoordinate2D(latitude: 33.9410, longitude: -83.4349)
        
        let destCampus = Destination(
                    name: "Zell B. Miller Learning Center",
                    address: "48 Baxter Street, University of Georgia, Athens, GA 30602",
                    coordinate: ugaCoord,
                    isStarred: true,
                    lastVisited: today
                )
                
                let destDowntown = Destination(
                    name: "Thai Spoon",
                    address: "149 N Lumpkin St, Athens, GA 30601",
                    coordinate: downtownCoord,
                    isStarred: false,
                    lastVisited: yesterday
                )
                
                let destTarget = Destination(
                    name: "Target",
                    address: "3065 Atlanta Hwy, Athens, GA 30606",
                    coordinate: targetCoord,
                    isStarred: false,
                    lastVisited: twoDaysAgo
                )
        
                let destHome = Destination(
                    name: "Home",
                    address: "175 international Drive, Athens, GA 30605",
                    coordinate: homeCoord,
                    isStarred: true,
                    lastVisited: today
                )
                
        return [
                    Trip(
                        date: today,
                        milesTenths: 65,
                        role: "Driver",
                        startAddress: "175 international Drive, Athens, GA 30605",
                        startCoordinates: homeCoord,
                        destination: destCampus,
                        routeCoordinates: []
                        
                    ),
                    Trip(
                        date: yesterday,
                        milesTenths: 40,
                        role: "Passenger",
                        startAddress: "48 Baxter Street, University of Georgia, Athens, GA 30602",
                        startCoordinates: ugaCoord,
                        destination: destDowntown,
                        routeCoordinates: []
                    ),
                    Trip(
                        date: twoDaysAgo,
                        milesTenths: 120,
                        role: "Driver",
                        startAddress: "175 international Drive, Athens, GA 30605",
                        startCoordinates: homeCoord,
                        destination: destTarget,
                        routeCoordinates: []
                    ),
                    
                    Trip(
                        date: today,
                        milesTenths: 65,
                        role: "Driver",
                        startAddress: "48 Baxter Street, University of Georgia, Athens, GA 30602",
                        startCoordinates: ugaCoord,
                        destination: destHome,
                        routeCoordinates: []
                    )
                ]
            }
        }

// MARK: - Map Annotation Item
    
struct MapAnnotationItem: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
    let title: String?
    
    // "routeDot", "recent", or "starred"
    let type: String
}

// MARK: - MapView


struct MapView: View {
    @EnvironmentObject var driveData: DriveData

        @State private var region = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 33.9496, longitude: -83.3743),
            span: MKCoordinateSpan(latitudeDelta: 0.15, longitudeDelta: 0.15)
        )

        private var trips: [Trip] {
            driveData.trips
        }
    
    // Trips in the last 3 days
    private var recentTrips: [Trip] {
        let calendar = Calendar.current
        guard let threeDaysAgo = calendar.date(byAdding: .day, value: -3, to: Date()) else {
            return []
        }
        return trips.filter { $0.date >= threeDaysAgo }
    }
    
    private var recentDestinations: [Destination] {
            let recent = recentTrips.map { $0.destination }
            // De-dupe by address
            return Array(Dictionary(grouping: recent, by: { $0.address }).values.compactMap { $0.first })
        }
    
    // All starred destinations
    private var starredDestinations: [Destination] {
        trips
            .map { $0.destination }
            .filter { $0.isStarred }
    }
    
    // Combined list of items to show on the map
    private var mapItems: [MapAnnotationItem] {
        var items: [MapAnnotationItem] = []
        
        // 1) Past roads driven → route dots
        for trip in trips {
            for coord in trip.routeCoordinates {
                items.append(
                    MapAnnotationItem(
                        coordinate: coord,
                        title: nil,
                        type: "routeDot"
                    )
                )
            }
        }
        
        // 2) Recent destinations (last 3 days)
        for trip in recentTrips {
            items.append(
                MapAnnotationItem(
                    coordinate: trip.destination.coordinate,
                    title: trip.destination.name,
                    type: trip.destination.isStarred ? "starred" : "recent"
                )
            )
        }
        
        // 3) Starred locations (always visible + labelled)
        for dest in starredDestinations {
            items.append(
                MapAnnotationItem(
                    coordinate: dest.coordinate,
                    title: dest.name,
                    type: "starred"
                )
            )
        }
        
        return items
    }
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 16) {
                    Text("Driving Map")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                        .padding(.top, 12)
                    
                    Map(coordinateRegion: $region, annotationItems: mapItems) { item in
                        MapAnnotation(coordinate: item.coordinate) {
                            annotationView(for: item)
                        }
                    }
                    .frame(height: 360)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .padding(.horizontal)
                    
                    // Legend
                    HStack(spacing: 16) {
                        HStack(spacing: 6) {
                            Circle()
                                .fill(Color.yellow.opacity(0.9))
                                .frame(width: 8, height: 8)
                            Text("Past roads")
                                .foregroundColor(.white.opacity(0.8))
                                .font(.caption)
                        }
                        
                        HStack(spacing: 6) {
                            Image(systemName: "mappin.circle.fill")
                                .foregroundColor(.cyan)
                            Text("Recent (3 days)")
                                .foregroundColor(.white.opacity(0.8))
                                .font(.caption)
                        }
                        
                        HStack(spacing: 6) {
                            Image(systemName: "star.circle.fill")
                                .foregroundColor(.yellow)
                            Text("Starred")
                                .foregroundColor(.white.opacity(0.8))
                                .font(.caption)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                    
                    // Starred places list
                                        if !starredDestinations.isEmpty {
                                            VStack(alignment: .leading, spacing: 8) {
                                                Text("Starred Places")
                                                    .font(.headline)
                                                    .foregroundColor(.white)
                                                    .padding(.horizontal)
                                                
                                                ForEach(starredDestinations, id: \.id) { dest in
                                                    PlaceCardView(destination: dest)
                                                        .padding(.horizontal)
                                                }
                                            }
                                        }
                    
                    // Recent places list
                                        if !recentDestinations.isEmpty {
                                            VStack(alignment: .leading, spacing: 8) {
                                                Text("Recent Places")
                                                    .font(.headline)
                                                    .foregroundColor(.white)
                                                    .padding(.horizontal)
                                                
                                                ForEach(recentDestinations, id: \.id) { dest in
                                                    PlaceCardView(destination: dest)
                                                        .padding(.horizontal)
                                                }
                                            }
                                        }
                    
                    Spacer(minLength: 24)
                }
            }
        }
    }
                
    @ViewBuilder
       private func annotationView(for item: MapAnnotationItem) -> some View {
           if item.type == "routeDot" {
               Circle()
                   .fill(Color.yellow.opacity(0.8))
                   .frame(width: 6, height: 6)
               
           } else if item.type == "recent" {
               VStack(spacing: 2) {
                   Image(systemName: "mappin.circle.fill")
                       .font(.title3)
                       .foregroundColor(.cyan)
                   if let title = item.title {
                       Text(title)
                           .font(.caption2)
                           .foregroundColor(.white)
                           .padding(.horizontal, 4)
                           .background(Color.black.opacity(0.6))
                           .cornerRadius(6)
                   }
               }
               
           } else if item.type == "starred" {
               VStack(spacing: 2) {
                   Image(systemName: "star.circle.fill")
                       .font(.title3)
                       .foregroundColor(.yellow)
                   if let title = item.title {
                       Text(title)
                           .font(.caption2.bold())
                           .foregroundColor(.black)
                           .padding(.horizontal, 6)
                           .padding(.vertical, 2)
                           .background(Color.yellow)
                           .cornerRadius(8)
                   }
               }
           }
       }
   }

// Place card used under map
struct PlaceCardView: View {
    var destination: Destination
    
    private var dateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: destination.lastVisited)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(destination.name)
                    .font(.subheadline.bold())
                    .foregroundColor(.white)
                Spacer()
                if destination.isStarred {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                }
            }
            
            Text(destination.address)
                .font(.caption)
                .foregroundColor(.white.opacity(0.7))
                .lineLimit(2)
            
            Text("Last visited: \(dateString)")
                .font(.caption2)
                .foregroundColor(.white.opacity(0.6))
        }
        .padding()
        .background(Color.white.opacity(0.06))
        .cornerRadius(16)
    }
}

#Preview {
    let data = DriveData()
    data.trips = Trip.sampleTrips
    return NavigationView {
        MapView()
    }
    .environmentObject(data)
}
