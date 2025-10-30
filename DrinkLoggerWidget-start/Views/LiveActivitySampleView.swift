//
//  LiveActivitySampleView.swift
//  DrinkLogger-starter
//
//  Created by Gerson Janhuel on 29/10/25.
//

import SwiftUI
import ActivityKit


struct LiveActivitySampleView: View {
    @State var timerManager = TimerManager()
    
    var body: some View {
        VStack {
            
            Text("Live tracking your drink intake.")
            
            Button("Start activity") {
                //timerManager.startTimer(duration: 10, name: "My Timer")
            }
            .padding()

            Button("End activity") {
                //timerManager.endTimer()
            }
            .padding()
            
            
            
                
        }
        
        
    }
}

#Preview {
    LiveActivitySampleView()
}
