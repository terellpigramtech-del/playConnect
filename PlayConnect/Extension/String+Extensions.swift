import Foundation

extension String {
    var isValidEmail: Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailTest = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: self)
    }
    
    func isValidPassword() -> (
        hasOnelowerCaseLetter: Bool,
        hasOneUpperCaseLetter: Bool,
        hasOneDigit: Bool,
        hasOneSpecialChararter: Bool,
        hasAtLeast8Characters: Bool
    ) {
        
        let lowerCaseRegex = "(?s).*?[a-z].*"
        let lowerCasePredicate = NSPredicate(format: "SELF MATCHES %@", lowerCaseRegex)
        let hasLowerCaseLetter = lowerCasePredicate.evaluate(with: self)
        
        let upperCaseRegex = "(?s).*?[A-Z].*"
        let upperCasePredicate = NSPredicate(format: "SELF MATCHES %@", upperCaseRegex)
        let hasUpperCaseLetter = upperCasePredicate.evaluate(with: self)
        
        let oneDigitRegex = "^[^\\d]*\\d[^\\d]*$"
        let oneDigitPredicate = NSPredicate(format: "SELF MATCHES %@", oneDigitRegex)
        let hasOneDigit = oneDigitPredicate.evaluate(with: self)
        
        let spacialCharacterRegex = ".*\\P{Alnum}.*"
        let specialChararterPredicate = NSPredicate(format: "SELF MATCHES %@", spacialCharacterRegex)
        let hasSpecialCharacter = specialChararterPredicate.evaluate(with: self)
        
        let eightCharaterRegex = "^[A-Za-z\\d!@#$%^&*()\\-_=+\\[{\\]}|;:'\",.<>/?~]{8,}$"
        let eightCharacterPredicate = NSPredicate(format: "SELF MATCHES %@", eightCharaterRegex)
        let hasAtLeast8Characters = eightCharacterPredicate.evaluate(with: self)
        
        return (
            hasLowerCaseLetter,
            hasUpperCaseLetter,
            hasOneDigit,
            hasSpecialCharacter,
            hasAtLeast8Characters
        )
    }
}
