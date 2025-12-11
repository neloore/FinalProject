//
//  ContentView.swift
//  FinalProject
//
//  Created by Neha Eloore on 11/12/25.
//

// a little lost on how to go about the design, I like this but it may be too minimal. The HomeView and NewRideView both look much better to me, so might have to play around more with this later.

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var driveData: DriveData
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    
                    Text("Drive Buddy")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                        .padding(.top, 20)
                    
                    // added a custom 'logo' I made through Canva. Might want to add more images throughout/little details in phase 2 of the app.
                    Image("DriveBuddyLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200)
                    
                    //Home
                    NavigationLink(destination:
                        HomeView()
                    ) {
                        HStack(spacing: 12) {
                            Image(systemName: "house.fill")
                                .foregroundColor(.white)
                            Text("Home")
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding()
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(12)
                    }
                    
                    //Map
                    NavigationLink(destination: MapView()) {
                        HStack(spacing: 12) {
                            Image(systemName: "map")
                                .foregroundColor(.white)
                            Text("Map")
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding()
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(12)
                    }
                    
                    NavigationLink(
                        destination: NewRideView()
                    ) {
                        HStack(spacing: 12) {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.white)
                            Text("Add Ride")
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding()
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(12)
                    }
                    
                    //Stats
                    NavigationLink(destination:
                        StatsView()
                    ) {
                        HStack(spacing: 12) {
                            Image(systemName: "chart.bar")
                                .foregroundColor(.white)
                            Text("Stats")
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding()
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(12)
                    }
        
                }
                .padding(.horizontal, 40)
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(DriveData())
}
