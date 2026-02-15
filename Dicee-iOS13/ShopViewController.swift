//
//  ShopViewController.swift
//  Dicee-iOS13
//
//  Created by Nick Griffith on 2/14/26.
//  Copyright © 2026 London App Brewery. All rights reserved.
//

import Foundation
import UIKit

class ShopViewController: UIViewController {
    
    @IBOutlet weak var tokenAmount: UILabel!
    @IBAction func BuyExtraSix(_ sender: UIButton) {
        if GameState.shared.spendableTokens >= 500 {
            GameState.shared.spendableTokens -= 500
            GameState.shared.diceImagesArray.append(UIImage(imageLiteralResourceName: "DiceSix"))
            let alert = UIAlertController(
                title: "Purchase made!",
                message: "There is now an extra six in your dice pool!",
                preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "Yay!", style: .default))
            present(alert, animated: true)
            tokenAmount.text = String(GameState.shared.spendableTokens)
            
        }
        else{
            let alert = UIAlertController(
                title: "Not enough money...",
                message: "Get back to rolling!",
                preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "Fine...", style: .default))
            present(alert, animated: true)
        }
        tokenAmount.text = String(GameState.shared.spendableTokens)
    }
    
    @IBAction func BuyChampionsTrophy(_ sender: UIButton){
        if GameState.shared.spendableTokens >= 3000 {
                    GameState.shared.spendableTokens -= 3000
                    GameState.shared.isChampion = true
                    let alert = UIAlertController(
                        title: "Purchase made!",
                        message: "You are the ultimate Dicee champion!!!!",
                        preferredStyle: .alert)
                    
                    alert.addAction(UIAlertAction(title: "Yay!", style: .default))
                    present(alert, animated: true)
                    tokenAmount.text = String(GameState.shared.spendableTokens)
                    
                }
                else{
                    let alert = UIAlertController(
                        title: "You are not the champion yet...",
                        message: "Get back to rolling!",
                        preferredStyle: .alert)
                    
                    alert.addAction(UIAlertAction(title: "Fine...", style: .default))
                    present(alert, animated: true)
                    tokenAmount.text = String(GameState.shared.spendableTokens)
                }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        tokenAmount.text = String(GameState.shared.spendableTokens)
    }
}
