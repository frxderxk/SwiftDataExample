//
//  AddNoteView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//

import SwiftData
import SwiftUI

struct AddNoteView: View {

    @State private var name = ""
    @State private var text = ""
    @State private var folder: Folder?

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    private var isFormValid: Bool {
        !name.isEmpty && !text.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Titel", text: $name)
                    TextEditor(text: $text)
                        .frame(height: 200)
                }
                Section {
                    FolderPicker(folder: $folder)
                }
                Section {
                    Button("Speichern") {
                        let note = Note(name: name, text: text, folder: folder)
                        context.insert(note)
                        try? context.save()
                        dismiss()
                    }.disabled(!isFormValid)
                }
            }
            .navigationTitle("Neue Notiz")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        dismiss()
                    }, label: {
                        Image(systemName: "multiply.circle")
                    })
                }
            }
        }
    }
}

#Preview {
    AddNoteView()
}
