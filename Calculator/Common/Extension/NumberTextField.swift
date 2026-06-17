//
//  NumberTextField.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 3/4/26.
//

import Foundation
import UIKit
class NumberTextField: UITextField {
    
    var allowDecimal: Bool = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        delegate = self
        keyboardType = allowDecimal ? .decimalPad : .numberPad
    }
}

extension NumberTextField: UITextFieldDelegate {
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        if string.isEmpty { return true }
        
        if allowDecimal {
            let currentText = textField.text ?? ""
            let newText = (currentText as NSString).replacingCharacters(in: range, with: string)
            return NSPredicate(format: "SELF MATCHES %@", "^[0-9]*\\.?[0-9]*$").evaluate(with: newText)
        }
        
        return string.unicodeScalars.allSatisfy { CharacterSet.decimalDigits.contains($0) }
    }
}


