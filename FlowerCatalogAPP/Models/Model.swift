//
//  Model.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import Foundation
import SwiftUI

// MARK: - Flower Model
final class Flower: Identifiable, Decodable {
    var id: Int
    var name: String
    var details: String
    var lifespan: String
    var color: String
    var length: String
    var looksBestWith: String
    var picture: String

    init(id: Int, name: String, details: String, lifespan: String, color: String, length: String, looksBestWith: String, picture: String) {
        self.id = id
        self.name = name
        self.details = details
        self.lifespan = lifespan
        self.color = color
        self.length = length
        self.looksBestWith = looksBestWith
        self.picture = picture
    }

    private enum CodingKeys: String, CodingKey {
        case id
        case name = "სახელი"
        case details = "დეტალები"
        case lifespan = "სიცოცხლის ხანგრძლივობა"
        case color = "ფერი"
        case length = "სიმაღლე"
        case looksBestWith = "ყველაზე კარგად გამოიყურება"
        case picture = "სურათი"
    }
}


// MARK: - Care Tips Model
final class FlowerCareTip: Identifiable, Decodable {
    var id: Int
    var title: String
    var tip: String
    var picture: String

    init(id: Int, title: String, tip: String, picture: String) {
        self.id = id
        self.title = title
        self.tip = tip
        self.picture = picture
    }
}


// MARK: - Store Model
final class Store: Identifiable, Decodable {
    var id: Int
    var name: String
    var address: String
    var phone: String 
    var picture: String

    init(id: Int, name: String, address: String, phone: String, picture: String) {
        self.id = id
        self.name = name
        self.address = address
        self.phone = phone
        self.picture = picture
    }

    private enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case address = "address"
        case phone = "phone"
        case picture = "picture"
    }
}

struct StoreResponse: Decodable {
    var Store: [Store]
}



