//
//  ContentView.swift
//  WeSplit
//
//  Created by Keniel Melesio on 9/10/25.
//
//In a struct if var is changing wrap it with State and make it private as it is a common practice.
import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberofPeople = 2
    @State private var tipPercentage = 20
    
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = [10, 15, 20, 25,0] // IF I wanted a wider range I can run a ex: 0..<101
    
    var totalPerPerson: Double {
        // Calculations
        let peopleCount = Double(numberofPeople + 2)
        let tipSelection = Double(tipPercentage)
        
        let tipValue = checkAmount / 100 * tipSelection
        let grandTotal = checkAmount + tipValue
        let amountPerPerson = grandTotal / peopleCount
        
        return amountPerPerson
    }
    var body: some View {
        NavigationStack{
            Form {
                Section("Enter bill smount"){
                    TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    Picker("Number of people",selection:
                            $numberofPeople){
                        ForEach(2..<100){
                            Text("\($0) people")
                        }
                    }
                            .pickerStyle(.navigationLink)
                    
                }
                Section("How much Tip do you want to leave?"){
                    Picker("Tip Percentage",selection: $tipPercentage){
                        ForEach(tipPercentages, id: \.self){
                            Text($0, format: .percent)
                        }
                    }
                    .pickerStyle(.segmented)// Use .navigationLink to bring it to a new page.
                }
                
                Section("Amount Per Person (We Splitting)"){
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
                Section("Total bill Amount + tip without spliting"){
                    Text(checkAmount + (checkAmount/100 * Double (tipPercentage)), format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }
            .navigationTitle(Text("WeSplit"))
            .toolbar{
                if amountIsFocused{
                    Button("Done"){
                        amountIsFocused = false
                    }
                }
            }
        }
    }
}
/*
 Add another section showing the total amount for the check
 -i.e., the original amount plus tip value, without dividing by the number of people. (COMPLETED)
 
 
 Change the tip percentage picker to show a new screen rather than using a segmented control, and give it a wider range of options - everything from 0% to 100%.
 Tip: use the range 0..101 for your range rather than a fixed array.(COMPLETED)
 
 */

#Preview {
    ContentView()
}
