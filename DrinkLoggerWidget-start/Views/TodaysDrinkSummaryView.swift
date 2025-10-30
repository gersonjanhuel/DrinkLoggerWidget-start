//
//  TodaysDrinkSummaryView.swift
//  DrinkLogger
//
//  Created by Gerson Janhuel on 23/10/25.
//

import SwiftUI


struct TodaysDrinkSummaryView: View {
    var summary : [String:Int]
    
    var body: some View {
        VStack {
            Rectangle()
                .frame(height: 5)
                .foregroundStyle(.black)
            
            
            ForEach(Array(summary), id: \.key) { (key, value) in
                HStack {
                    Text("\(key): ")
                    Text("\(value) ml")
                    
                }
                .font(.title)
                .foregroundStyle(.white)
            }
            
            Rectangle()
                .frame(height: 5)
                .foregroundStyle(.black)
            
        }
        .background(.purple)
        
    }
}

#Preview {
    TodaysDrinkSummaryView(summary: ["Water": 10, "Coffee": 5])
}
