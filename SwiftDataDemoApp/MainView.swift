//
//  MainView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//

import SwiftUI
import SwiftData

struct MainView: View {
    @Environment(\.modelContext) private var modelContext

    
    @State private var name = ""
    @State private var noteDiscription = ""
    @Environment(\.dismiss) private var dismiss
    
    private var isFormValid: Bool {
        !name.isEmpty && !noteDiscription.isEmpty
    }

    var body: some View {
        
        TabView {
            Tab("Notizen", systemImage: "note") {
                NoteListView()
            }
            Tab("Ordner", systemImage: "square.grid.2x2.fill") {
                FolderView()
            }
        }
        
        /*
        NavigationStack {
            VStack {
                NoteListView(notes: notes)
                    .navigationTitle("Notizen App")
                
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
         */
        
    }
}


#Preview {
    MainView()
        .modelContainer(for: [Note.self, Folder.self], inMemory: true)
}
