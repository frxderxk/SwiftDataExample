//
//  AddNoteButton.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 21.11.25.
//

import Foundation
import SwiftUI

struct AddNoteButton: View {
    
    @State var showSheet = false
    
    var body: some View {
        Button(action: {
            showSheet = true
        }, label: {
                Image(systemName: "plus")
        })
        .sheet(isPresented: $showSheet) {
            AddNoteView()
        }
    }
}

#Preview {
    AddNoteButton()
}
