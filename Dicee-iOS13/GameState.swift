//
//  GameState.swift
//  Dicee-iOS13
//
//  Created by Nick Griffith on 2/14/26.
//  Copyright © 2026 London App Brewery. All rights reserved.
//

import Foundation
import UIKit
class GameState {
    static let shared = GameState()
    private init() {}
    var isChampion = false
    var spendableTokens: Int = 0
    var diceImagesArray = [
        UIImage(imageLiteralResourceName: "DiceOne"),
        UIImage(imageLiteralResourceName: "DiceTwo"),
        UIImage(imageLiteralResourceName: "DiceThree"),
        UIImage(imageLiteralResourceName: "DiceFour"),
        UIImage(imageLiteralResourceName: "DiceFive"),
        UIImage(imageLiteralResourceName: "DiceSix")]
}
