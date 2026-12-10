//
//  q3.swift
//  control
//

import SwiftUI

struct CounterView: View {
    @State private var count = 7

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Counter")
                .font(.system(size: 18, weight: .bold))

            HStack {
                VStack(spacing: 12) {
                    Text("\(count)")
                        .font(.system(size: 64, weight: .bold))
                        .foregroundColor(.primary)

                    Text("normal")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity)

                VStack(spacing: 12) {
                    Text("20")
                        .font(.system(size: 64, weight: .bold))
                        .foregroundColor(.red)

                    Text("red at maximum")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity)
            }

            HStack {
                Text("Count (0 to 20)")
                    .font(.system(size: 14))

                Spacer()

                HStack(spacing: 0) {
                    Button {
                        if count > 0 {
                            count -= 1
                        }
                    } label: {
                        Image(systemName: "minus")
                            .frame(width: 40, height: 30)
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(width: 1, height: 24)

                    Button {
                        if count < 20 {
                            count += 1
                        }
                    } label: {
                        Image(systemName: "plus")
                            .frame(width: 40, height: 30)
                    }
                }
                .foregroundColor(.primary)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.4), lineWidth: 1.5)
                }
            }
            .font(.system(size: 14, weight: .semibold))

            Text("Stepper range: 0...20")
                .font(.system(size: 12))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity)
                .padding(.top, 8)

        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1.5)
        }
        .padding(10)
        .background(Color(red: 0.96, green: 0.955, blue: 0.93))
    }
}

#Preview {
    CounterView()
}
