//
//  q6.swift
//  UIExerice
//

import SwiftUI

struct FAQ: Identifiable {
    var id = UUID()
    var question: String
    var answer: String
    init(_ q: String, _ a: String){
        question = q
        answer = a
    }
}

struct faqScreen: View {
    let faqs: [FAQ] = [FAQ("What is a List in SwiftUI?", "A List shows rows of data in a single scrolling column."),
                       FAQ("What is Identifiable", "It is a protocol which can be conformed to make each instance of a structure uniquely identifiable based on its ID."),
                       FAQ("What use Section?", "Section provides us a way to differentiate groups within a list and provide them a header and footer."),
                       FAQ("What is DisclosureGroup?", "It helps us add an interactive row which can be expanded to reveal more information."),
                       FAQ("How does OutlineGroup work?", "It is used to display multiple rows expanded from a single row, mostly used in recursive structures.")]
    
    var body: some View {
        NavigationView{
            List{
                Section{
                    ForEach(faqs){ faq in
                        DisclosureGroup(){
                            Text(faq.answer)
                                .foregroundStyle(.gray)
                        } label: {
                            Text(faq.question)
                        }
                    }
                } header: {
                    Text("HELP CENTRE")
                }
            }
            .navigationTitle("FAQ")
        }
    }
}

#Preview {
    faqScreen()
}
