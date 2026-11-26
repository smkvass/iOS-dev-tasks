//
//  Hero.swift
//  Superhero
//
//  Created by Сая Смакова on 25.11.2026.
//


import Foundation

struct Hero: Codable {
    let id: Int
    let name: String
    let images: HeroImages
    let appearance: HeroAppearance
    let powerstats: HeroPowerstats
    let biography: HeroBiography
}

struct HeroImages: Codable {
    let md: String
    let lg: String
}

struct HeroAppearance: Codable {
    let gender: String?
    let race: String?
    let height: [String]?
    let weight: [String]?
    let eyeColor: String?
    let hairColor: String?
}

struct HeroPowerstats: Codable {
    let intelligence: Int?
    let strength: Int?
    let speed: Int?
    let durability: Int?
    let power: Int?
    let combat: Int?
}

struct HeroBiography: Codable {
    let fullName: String?
    let publisher: String?
    let alignment: String?
    let placeOfBirth: String?
}
