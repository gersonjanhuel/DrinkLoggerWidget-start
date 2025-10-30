//
//  AddDrinkLogSheetView.swift
//  DrinkLogger
//
//  Created by Gerson Janhuel on 21/10/25.
//
import SwiftUI
import SwiftData

struct AddDrinkLogSheetView: View {
    @Environment(LoggerDataManager.self) var loggerDataManager: LoggerDataManager
    
    @Query(sort: \DrinkCategory.name, order: .forward) var allCategories: [DrinkCategory]
    
    @State private var newTime: Date = .now
    @State private var newAmountString: String = ""
    @State private var selectedCategory: DrinkCategory?
    
    @Binding var showAddSheet: Bool
    
    var body: some View {
        NavigationStack {
            Form {
                DatePicker("Time", selection: $newTime, displayedComponents: .hourAndMinute)
                
                Picker("Category", selection: $selectedCategory) {
                    ForEach(allCategories, id: \.self) { category in
                        Text(category.name).tag(category)
                    }
                }
                
                TextField("Amount (ml)", text: $newAmountString)
                    .keyboardType(.numberPad)
            }
            .navigationTitle("Log new drink")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        showAddSheet = false
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        loggerDataManager.logNewDrink(time: newTime, quantity: Int(newAmountString) ?? 0, drinkCategory: selectedCategory ?? allCategories.first!)
                        
                        showAddSheet = false
                    }
                }
            }
            .onAppear {
                selectedCategory = allCategories.first
            }
        }
    }
}
