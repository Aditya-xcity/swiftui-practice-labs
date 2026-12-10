//
//  q10.swift
//  UIExerice
//


import SwiftUI

struct LibraryView: View {
    @State private var isCollapsed = false
    @State private var showCategories = true
    @State private var showFloor1 = true

    private let books = [
        ("Swift in Depth", "Tjeerd in 't Veen"),
        ("Clean Code", "Robert C. Martin"),
        ("Algorithms", "Cormen et al.")
    ]

    private let categories = [
        "Programming",
        "Mathematics",
        "Design"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 26) {
            HStack {
                Text("Library")
                    .font(.system(size: 30, weight: .bold))

                Spacer()

                Button(isCollapsed ? "Expand" : "Collapse") {
                    isCollapsed.toggle()
                    showCategories = !isCollapsed
                    showFloor1 = !isCollapsed
                }
                .font(.system(size: 16))
                .foregroundColor(.blue)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("BOOKS")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                    .padding(.leading, 16)

                VStack(spacing: 0) {
                    ForEach(Array(books.enumerated()), id: \.offset) { index, book in
                        HStack(spacing: 14) {
                            Image(systemName: "book.closed.fill")
                                .foregroundColor(.blue)
                                .font(.system(size: 16))

                            VStack(alignment: .leading, spacing: 2) {
                                Text(book.0)
                                    .font(.system(size: 16))

                                Text(book.1)
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                            }

                            Spacer()
                        }
                        .padding(.horizontal, 16)
                        .frame(height: 46)

                        if index != books.count - 1 {
                            Divider()
                                .padding(.leading, 48)
                        }
                    }
                }
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))

                Text("3 books in the library")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                    .padding(.leading, 16)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("BROWSE")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                    .padding(.leading, 16)

                VStack(spacing: 0) {
                    Button {
                        showCategories.toggle()
                    } label: {
                        HStack(spacing: 14) {
                            Image(systemName: "tag.fill")
                                .foregroundColor(.green)

                            Text("Categories")
                                .foregroundColor(.primary)

                            Spacer()

                            Image(systemName: showCategories ? "chevron.down" : "chevron.right")
                                .foregroundColor(.gray)
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .padding(.horizontal, 16)
                        .frame(height: 46)
                    }
                    .buttonStyle(.plain)

                    if showCategories {
                        ForEach(categories, id: \.self) { category in
                            Divider()
                                .padding(.leading, 16)

                            HStack {
                                Text(category)
                                    .font(.system(size: 16))
                                    .padding(.leading, 38)

                                Spacer()
                            }
                            .frame(height: 44)
                        }
                    }
                }
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("LIBRARY LAYOUT")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                    .padding(.leading, 16)

                VStack(spacing: 0) {
                    Button {
                        showFloor1.toggle()
                    } label: {
                        HStack(spacing: 14) {
                            Image(systemName: "square.split.2x2.fill")
                                .foregroundColor(.indigo)

                            Text("Floor 1")
                                .foregroundColor(.primary)

                            Spacer()

                            Image(systemName: showFloor1 ? "chevron.down" : "chevron.right")
                                .foregroundColor(.gray)
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .padding(.horizontal, 16)
                        .frame(height: 46)
                    }
                    .buttonStyle(.plain)

                    if showFloor1 {
                        ForEach(["Shelf A", "Shelf B"], id: \.self) { shelf in
                            Divider()
                                .padding(.leading, 16)

                            HStack(spacing: 14) {
                                Image(systemName: "folder.fill")
                                    .foregroundColor(.cyan)

                                Text(shelf)
                                    .font(.system(size: 16))

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 14, weight: .semibold))
                            }
                            .padding(.horizontal, 38)
                            .frame(height: 44)
                        }
                    }

                    Divider()
                        .padding(.leading, 16)

                    HStack(spacing: 14) {
                        Image(systemName: "square.split.2x2.fill")
                            .foregroundColor(.indigo)

                        Text("Floor 2")
                            .font(.system(size: 16))

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .padding(.horizontal, 16)
                    .frame(height: 44)
                }
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color(red: 0.95, green: 0.95, blue: 0.98))
    }
}


#Preview {
    LibraryView()
}
