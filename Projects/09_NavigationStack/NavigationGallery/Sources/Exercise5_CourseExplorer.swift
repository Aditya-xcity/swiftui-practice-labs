import SwiftUI

struct Instructor: Hashable {
    let name: String
    let bio: String
}

struct Lesson: Hashable {
    let number: Int
    let title: String
}

struct Course: Hashable {
    let title: String
    let instructor: Instructor
    let lessons: [Lesson]
}

struct CourseListView: View {
    @State private var path = NavigationPath()

    let courses = [
        Course(
            title: "Swift Fundamentals",
            instructor: Instructor(
                name: "Instructor 1",
                bio: "10 years of iOS teaching."
            ),
            lessons: [
                Lesson(number: 1, title: "Variables"),
                Lesson(number: 2, title: "Functions"),
            ]
        ),
        Course(
            title: "SwiftUI Essentials",
            instructor: Instructor(
                name: "Instructor 2",
                bio: "iOS app developer and trainer."
            ),
            lessons: [
                Lesson(number: 1, title: "Views"),
                Lesson(number: 2, title: "Navigation"),
            ]
        ),
        Course(
            title: "App Design",
            instructor: Instructor(
                name: "Instructor 3",
                bio: "Mobile app interface designer."
            ),
            lessons: [
                Lesson(number: 1, title: "Layout"),
                Lesson(number: 2, title: "Colors"),
            ]
        ),
    ]

    var body: some View {
        NavigationStack(path: $path) {
            List(courses, id: \.self) { course in
                NavigationLink(value: course) {
                    Text(course.title)
                }
            }
            .navigationTitle("Courses")
            .navigationDestination(for: Course.self) { course in
                CourseDetailView(course: course, path: $path)
            }
            .navigationDestination(for: Lesson.self) { lesson in
                LessonView(lesson: lesson, path: $path)
            }
            .navigationDestination(for: Instructor.self) { instructor in
                InstructorView(instructor: instructor, path: $path)
            }
        }
    }
}

struct CourseDetailView: View {
    let course: Course
    @Binding var path: NavigationPath

    var body: some View {
        List {
            Section("Instructor") {
                NavigationLink(value: course.instructor) {
                    Text(course.instructor.name)
                }
            }

            Section("Lessons") {
                ForEach(course.lessons, id: \.self) { lesson in
                    NavigationLink(value: lesson) {
                        Text("\(lesson.number). \(lesson.title)")
                    }
                }
            }
        }
        .navigationTitle(course.title)
    }
}

struct LessonView: View {
    private var lessonSummary: String {
        switch lesson.title {
        case "Variables":
            return
                "Use let for constants and var for values that change. Swift infers types from their initial values."
        case "Functions":
            return
                "Declare reusable behavior with func. Parameters supply input, and a return type describes the output."
        case "Views":
            return
                "A SwiftUI view describes its interface in a body property. Compose small views to create larger screens."
        case "Navigation":
            return
                "Use NavigationStack and NavigationLink to move between screens. A navigation path can control the stack."
        case "Layout":
            return
                "Use stacks, alignment, and spacing to arrange content. Flexible frames help layouts adapt to different screens."
        default:
            return
                "Use semantic colors such as primary and secondary so content adapts to light and dark appearances."
        }
    }

    let lesson: Lesson
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 12) {
            Text("Lesson \(lesson.number)")
                .font(.title2)
                .bold()

            Text(lesson.title)
                .font(.largeTitle)

            Text(lessonSummary)
            Text("Depth: \(path.count)")
        }
        .padding()
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Home") {
                    path.removeLast(path.count)
                }
            }
        }
    }
}

struct InstructorView: View {
    let instructor: Instructor
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)

            Text(instructor.name)
                .font(.largeTitle)
                .bold()

            Text(instructor.bio)
            Text("Depth: \(path.count)")
        }
        .padding()
        .navigationTitle(instructor.name)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Home") {
                    path.removeLast(path.count)
                }
            }
        }
    }
}

#Preview {
    CourseListView()
}
