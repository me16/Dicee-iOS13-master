import UIKit

class ViewController: UIViewController {

    var winStreak = 0
    
    
    
    
    @IBOutlet weak var diceImageView1: UIImageView!
    @IBOutlet weak var diceImageView2: UIImageView!
    @IBOutlet weak var championTrophy: UIImageView!
    @IBOutlet weak var TokenAmount: UILabel!
    
    @IBAction func rollButtonPressed(_ sender: UIButton) {
        var leftDiceNumber = Int.random(in: 0...GameState.shared.diceImagesArray.count - 1)
        var rightDiceNumber = Int.random(in: 0...GameState.shared.diceImagesArray.count - 1)
        if leftDiceNumber > 5{
            leftDiceNumber = 5
        }
        if rightDiceNumber > 5{
            rightDiceNumber = 5
        }
        diceImageView1.image = GameState.shared.diceImagesArray[leftDiceNumber]
        diceImageView2.image = GameState.shared.diceImagesArray[rightDiceNumber]
        if GameState.shared.isChampion == true{
            championTrophy.image = UIImage(imageLiteralResourceName: "trophy-png-23")
        }
        if leftDiceNumber == rightDiceNumber {
            
            if winStreak == 0 {
                let alert = UIAlertController(
                    title: "Rolled the same number on both dice!",
                    message: "+20 Tokens!",
                    preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
            } else {
                let alert = UIAlertController(
                    title: "Win streak!",
                    message: "+" + String(20 * (1 + winStreak)) + " Tokens!",
                    preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
            }
            
            GameState.shared.spendableTokens += 20 * (1 + winStreak)
            winStreak += 1
            
        } else {
            winStreak = 0
        }
        
        TokenAmount.text = String(GameState.shared.spendableTokens)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        TokenAmount.text = String(GameState.shared.spendableTokens)
    }
}
