//
//  Note.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//
import Foundation
import SwiftData

@Model
final class Note: Identifiable {

    @Attribute(.unique) var id: String = UUID().uuidString
    var name: String
    var text: String

    init(id: String = UUID().uuidString, name: String, text: String) {
        self.id = id
        self.name = name
        self.text = text
    }
}
