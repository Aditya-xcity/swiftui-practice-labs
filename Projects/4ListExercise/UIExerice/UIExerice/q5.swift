//
//  q5.swift
//  UIExerice
//

import SwiftUI

struct Expense: Identifiable{
    var id = UUID()
    var title: String
    var amount: Int
    init(_ title: String, _ amount: Int){
        self.title = title
        self.amount = amount
    }
}

var expenses: [Expense] = [Expense("Groceries", 3200),
                           Expense("Electricity", 1450),
                           Expense("Internet", 799),
                           Expense("Transport", 1100),
                           Expense("Dining Out", 2250)]

struct ExpenseTracker: View {
    
    var total = expenses.reduce(0) { $0 + $1.amount }
    var body: some View {
        NavigationView{
            List{
                Section{
                    ForEach(expenses){ expense in
                        HStack{
                            Text(expense.title)
                            Spacer()
                            Text("₹\(expense.amount)")
                        }
                    }
                } header: {
                    HStack{
                        Image(systemName: "indianrupeesign.circle.fill")
                            .foregroundStyle(.blue)
                        Text("THIS MONTH")
                    }
                } footer: {
                    Text("Total: ₹\(total)")
                        .font(.system(size: 16))
                        .bold()
                    
                }
            }
            .navigationTitle("Expenses")
        }
    }
}

#Preview {
    ExpenseTracker()
}
