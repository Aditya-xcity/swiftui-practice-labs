//
//  CounterView.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct CounterView: View
{
    @State private var counter = Counter()

    var body: some View
    {
        let _ = Self._printChanges()

        VStack(spacing: 20)
        {
            Text(counter.title)
                .font(.title)

            Text("\(counter.count)")
                .font(.system(size: 56, weight: .bold))

            HStack
            {
                Button("-")
                {
                    counter.count -= counter.step
                }
                .buttonStyle(.bordered)

                Button("+")
                {
                    counter.count += counter.step
                }
                .buttonStyle(.borderedProminent)

                Button("Reset")
                {
                    counter.reset()
                }
                .buttonStyle(.bordered)
            }

            HStack
            {
                Button("Step −")
                {
                    if counter.step > 1
                    {
                        counter.step -= 1
                    }
                }

                Text("Step: \(counter.step)")

                Button("Step +")
                {
                    if counter.step < 10
                    {
                        counter.step += 1
                    }
                }
            }

            Button("Change title")
            {
                counter.title = counter.title == "My Counter" ? "Counter Updated" : "My Counter"
            }
        }
        .padding()
    }
}


#Preview
{
    CounterView()
}
