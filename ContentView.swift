//
//  ContentView.swift
//  WarCardGame
//
//  Created by Olivia Briggs on 12/27/25.
//  Followed tutorial by CodeWithChris on YouTube
//

import SwiftUI

struct ContentView: View {
    
    @State var playerCard = "card13"
    @State var cpuCard = "card11"
    
    @State var playerScore = 0
    @State var cpuScore = 0
    
    var body: some View {
        ZStack {
            Image("background-plain")
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                Image("logo")
                Spacer()
                
                HStack {
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(cpuCard)
                    Spacer()
                }
                
                Spacer()
                
                 
                Button{
                    dealCards()
                } label: {
                    Image("button")
                }
                
                Spacer()
                
                HStack {
                    Spacer()
                    VStack {
                        Text("Player")
                            .font(.headline)
                            .padding(.bottom)
                        Text(String(playerScore))
                            .font(.largeTitle)
                    }
                    Spacer()
                    VStack {
                        Text("CPU")
                            .font(.headline)
                            .padding(.bottom)
                        Text(String(cpuScore))
                            .font(.largeTitle)
                    }
                    Spacer()
                }
                .foregroundStyle(.white)
               Spacer()
            }
            .padding()
        }
    }
    
    func dealCards() {
        // Randomize card values
        var playerValue = Int.random(in: 2...14)
        var cpuValue = Int.random(in: 2...14)
        
        // Update card images
        playerCard = "card" + String(playerValue)
        cpuCard = "card" + String(cpuValue)
        
        // Calculate score
        if (playerValue > cpuValue) {
            playerScore += 1
        } else if (cpuValue > playerScore) {
            cpuScore += 1
        }
    }
}

#Preview {
    ContentView()
}
