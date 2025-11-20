//
//  ContentView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var notes: [Note]
    @State private var isPresented: Bool = false

    
    @State private var name = ""
    @State private var noteDiscription = ""
    @Environment(\.dismiss) private var dismiss
    
    private var isFormValid: Bool {
        !name.isEmpty && !noteDiscription.isEmpty
    }

    var body: some View {
        NavigationStack {
            VStack {
                NoteListView(notes: notes)
                    .navigationTitle("Note App")
            }
            .sheet(isPresented: $isPresented, content: {
                AddNoteListItemScreen()
            })
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresented = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}


#Preview {
    ContentView()
        .modelContainer(for: Note.self, inMemory: true)
}
