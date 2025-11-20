//
//  AddNoteListItemScreen.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//

import SwiftData
import SwiftUI

struct AddNoteListItemScreen: View {

    @State private var name = ""
    @State private var text = ""

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    private var isFormValid: Bool {
        !name.isEmpty && !text.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Enter Title", text: $name)
                TextField("Enter your notes", text: $text)
                Button("Save") {
                    let note = Note(name: name, text: text)
                    context.insert(note)
                    do {
                        try context.save()
                    } catch {
                        print(error.localizedDescription)
                    }
                    dismiss()
                }.disabled(!isFormValid)
            }
            .navigationTitle("Add item")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}
