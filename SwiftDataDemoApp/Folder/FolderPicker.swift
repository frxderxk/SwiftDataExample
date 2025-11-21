//
//  FolderPicker.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 21.11.25.
//

import Foundation
import SwiftUI
import SwiftData

struct FolderPicker: View {
    
    @Query var folders: [Folder]
    @Binding var folder: Folder?
    
    var body: some View {
        Picker("Ordner", selection: $folder) {
            ForEach(folders) { folder in
                Text(folder.name)
                    .tag(folder)
            }
        }
    }
}

#Preview {
    @Previewable @State var folder: Folder?
    FolderPicker(folder: $folder)
}
