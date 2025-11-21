//
//  NoteDetailView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//
import SwiftUI
import SwiftData

struct NoteDetailView: View {

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @Bindable var note: Note

    var body: some View {
        Form {
            Section {
                TextField("Titel", text: $note.name)
                TextEditor(text: $note.text)
                    .frame(height: 200)
            }
            Section {
                FolderPicker(folder: $note.folder)
            }
            Section {
                Button("Update") {
                    try? context.save()
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var note = Note(name: "Notiz Titel", text: "123")
    NavigationStack {
        NoteDetailView(note: note)
    }
}
