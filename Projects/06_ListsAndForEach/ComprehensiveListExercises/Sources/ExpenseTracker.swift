import SwiftUI

struct Expense: Identifiable {
    let id = UUID()
    let title: String
    let amount: Int
}

struct ExpenseTracker: View {

    let expenses = [
        Expense(title: "Groceries", amount: 320),
        Expense(title: "Electricity", amount: 140),
        Expense(title: "Internet", amount: 79),
        Expense(title: "Transport", amount: 110),
        Expense(title: "Dining Out", amount: 200),
    ]

    var body: some View {
        List {
            Section {
                ForEach(expenses) { expense in
                    HStack {
                        Text(expense.title)

                        Spacer()

                        Text("$\(expense.amount)")
                            .foregroundStyle(.gray)
                    }
                }
            } header: {
                VStack(alignment: .leading) {
                    Text("Expenses")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.primary)

                    HStack {
                        Image(systemName: "dollarsign.circle.fill")
                        Text("This Month")
                    }
                }
            } footer: {
                Text("Total: $\(expenses.reduce(0) { $0 + $1.amount })")
            }
        }
    }
}

#Preview {
    ExpenseTracker()
}
