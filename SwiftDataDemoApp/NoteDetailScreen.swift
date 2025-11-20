//
//  NoteDetailScreen.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//
import SwiftUI
import SwiftData

struct NoteDetailScreen: View {

    @State private var name: String = ""
    @State private var text: String = ""

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    let note: Note

    var body: some View {
        Form {
            TextField("Name", text: $name)
            TextField("Note description", text: $text)

            Button("Update") {
                note.name = name
                note.text = text

                do {
                    try context.save()
                } catch {
                    print(error.localizedDescription)
                }

                dismiss()
            }
        }.onAppear {
            name = note.name
            text = note.text
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Note.self, configurations: config)

    let note = Note(name: "Test Notiz", text: "123")
    
    NoteDetailScreen(note: note)
            .modelContainer(container)
    
}
