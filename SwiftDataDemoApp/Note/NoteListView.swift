//
//  NoteListView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//
import SwiftUI
import SwiftData

struct NoteListView: View {

    @Query var notes: [Note]
    @Environment(\.modelContext) private var context

    private func deleteTodo(indexSet: IndexSet) {
        indexSet.forEach { index in
            let note = notes[index]
            context.delete(note)

            do {
                try context.save()
            } catch {
                print(error.localizedDescription)
            }
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(notes, id: \.id) { note in
                    NavigationLink(value: note) {
                        VStack(alignment: .leading) {
                            Text(note.name)
                                .font(.title3)
                            Text(note.text)
                                .font(.caption)
                        }
                    }
                }.onDelete(perform: deleteTodo)
            }.navigationDestination(for: Note.self) { note in
                NoteDetailView(note: note)
            }.navigationTitle("Notizen")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    AddNoteButton()
                }
            }
            if(notes.isEmpty) {
                VStack {
                    Text("Keine Notizen vorhanden")
                        .opacity(0.5)
                    Spacer()
                }
            }
        }
    }
}

struct NoteListRow: View {
    var note: Note
    var body: some View {
        HStack {
            Text(note.name)
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Note.self, configurations: config)

    let note = Note(name: "Test Notiz", text: "123")
    
    NoteListView()
        .modelContainer(for: [Note.self], inMemory: true)
    
}
