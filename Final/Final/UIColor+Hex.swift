//
//  UIColor+Hex.swift
//  Final
//
//  Created by Сая Смакова on 16.12.2026.
//

import UIKit

extension UIColor {

    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(
            in: CharacterSet.alphanumerics.inverted
        )

        var value: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&value)

        let red = CGFloat((value >> 16) & 0xFF) / 255
        let green = CGFloat((value >> 8) & 0xFF) / 255
        let blue = CGFloat(value & 0xFF) / 255

        self.init(
            red: red,
            green: green,
            blue: blue,
            alpha: 1
        )
    }
}
