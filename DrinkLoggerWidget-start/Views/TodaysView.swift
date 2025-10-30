//
//  TodaysView.swift
//  DrinkLogger
//
//  Created by Gerson Janhuel on 20/10/25.
//

import SwiftUI
import SwiftData

struct TodaysView: View {
    @Environment(LoggerDataManager.self) var loggerDataManager
    @Environment(NavigationManager.self) var navigationManager
    
    @Query(sort: [SortDescriptor(\DrinkLog.time, order: .forward)]) var drinkLogs: [DrinkLog]
    
    @State private var showAddSheet = false
    @State private var showCalendarSheet = false
    @State private var selectedDate = Date()
    
    
    var body: some View {
        @Bindable var navigationManager = navigationManager
        
        NavigationStack(path: $navigationManager.path) {
            List {
                ForEach(filteredOrderedDrinkLogs) { drinkLog in
                    HStack(alignment: .top) {
                        Text(drinkLog.time.plainString())
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                            .padding(.trailing, 10)
                            .padding(.top, 2)
                        
                        HStack {
                            Text("\(drinkLog.amount)ml")
                                .font(.title2)
                            
                            Text("of \(drinkLog.drinkCategory!.name.lowercased())")
                            
                            Spacer()
                        }
                        
                    }
                    .font(.system(size: 20))
                    .padding(5)
                }
                .onDelete(perform: deleteItems)
            }
            .listStyle(.plain)
            .navigationTitle( Calendar.current.isDateInToday(selectedDate) ? "Today" : "\(selectedDate.formatted(date: .abbreviated, time: .omitted))")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        showCalendarSheet = true
                    } label: {
                        Image(systemName: "calendar")
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        // navigating to another view
                        navigationManager.path.append("LiveActivitySampleView")
                    } label: {
                        Image(systemName: "play.fill")
                    }
                    
                }
                
            }
            .sheet(isPresented: $showAddSheet) {
                AddDrinkLogSheetView(showAddSheet: $showAddSheet)
            }
            .sheet(isPresented: $navigationManager.openAddForm) {
                AddDrinkLogSheetView(showAddSheet: $navigationManager.openAddForm)
            }
            .sheet(isPresented: $showCalendarSheet) {
                VStack {
                    DatePicker(
                        "Select Date",
                        selection: $selectedDate,
                        displayedComponents: [.date]
                    )
                    .datePickerStyle(.graphical)
                    .labelsHidden()
                    .padding()
                    
                    Button {
                        showCalendarSheet = false
                    } label: {
                        Text("Done")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(
                                Capsule()
                                    .fill(Color.accentColor)
                            )
                            .foregroundColor(.white)
                            .padding(.horizontal)
                    }
                }
                .presentationDetents([.medium])
            }
            .navigationDestination(for: String.self) { value in
                if value == "LiveActivitySampleView" {
                    LiveActivitySampleView()
                }
            }
        }
    }
    
    // computed property to refresh the drink logs for the current date
    var filteredOrderedDrinkLogs: [DrinkLog] {
        let startOfDay = Calendar.current.startOfDay(for: selectedDate)
        let endOfDay = Calendar.current.date(byAdding: .day, value: 1, to: startOfDay)!
        
        let predicate = #Predicate<DrinkLog> {
            $0.time >= startOfDay && $0.time < endOfDay
        }
        let filteredDrinkLogs = try! drinkLogs.filter(predicate)
        
        let sortedFilteredDrinkLogs = filteredDrinkLogs.sorted {
            $0.time < $1.time
        }
        
        return sortedFilteredDrinkLogs
    }
    
    private func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            let log = filteredOrderedDrinkLogs[index]
            loggerDataManager.deleteLog(log)
        }
    }
}

#Preview("Today sample") {
    // sample data for preview only
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: DrinkLog.self, configurations: config)
    
    let context = container.mainContext
    
    let drinkCategory1 = DrinkCategory(name: "Water")
    let drinkCategory2 = DrinkCategory(name: "Coffee")
    
    let samples: [DrinkLog] = [
        DrinkLog(time: Date.time(hour: 8, minute: 10), quantity: 100, drinkCategory: drinkCategory1),
        DrinkLog(time: Date.time(hour: 12, minute: 30), quantity: 200, drinkCategory: drinkCategory2),
        DrinkLog(time: Date.time(hour: 14, minute: 45), quantity: 150, drinkCategory: drinkCategory1)
    ]
    
    samples.forEach { context.insert($0) }
    
    return TodaysView()
        .modelContainer(container)
}
