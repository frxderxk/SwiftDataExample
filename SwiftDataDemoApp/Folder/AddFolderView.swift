//
//  AddFolderView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 21.11.25.
//

import Foundation
import SwiftUI
import SwiftData

struct AddFolderView: View {
    
    @State private var name = ""
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            
            Form {
                
                Section {
                    TextField("Name", text: $name)
                }
                Section {
                    Button("Speichern") {
                        let folder = Folder(name: name)
                        modelContext.insert(folder)
                        dismiss()
                    }
                }
                
            }
        }
    }
}

#Preview {
    AddFolderView().modelContainer(for: Folder.self, inMemory: true)
}
