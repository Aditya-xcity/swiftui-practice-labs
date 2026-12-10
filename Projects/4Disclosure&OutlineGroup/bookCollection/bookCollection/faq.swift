//
//  faq.swift
//  bookCollection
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

struct sDisclosureGroup: View {
    @State var isExpanded = false
    let faqs: [FAQ] = [FAQ("What is SwiftUI", "Apple's declarative framework"),
                       FAQ("What is SwiftUI1", "Apple's declarative framework"),
                       FAQ("What is SwiftUI2", "Apple's declarative framework"),
                       FAQ("What is SwiftUI3", "Apple's declarative framework"),
                       FAQ("What is SwiftUI4", "Apple's declarative framework")]
    
    var body: some View {
        List{
            ForEach(faqs){ faq in
                DisclosureGroup(){
                    Text(faq.answer)
                } label: {
                    Text(faq.question)
                }
            }
            
        }
        Button("Expand All") {
            isExpanded.toggle()
        }
    }
}

#Preview {
    sDisclosureGroup()
}
