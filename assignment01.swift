import Foundation

print("=== Assignment 1.1: Variables and Data Types ===")

// Basic data types demonstration
let firstName: String = "Mervenur"
let lastName: String = "Yılmaz"
let age: Int = 25
let height: Double = 1.78 
let isStudent: Bool = false
let profession: String = "Software Developer"
let experienceYears: Int = 3

// Optional variables for safe coding
var phoneNumber: String? = "+905546529702"
var email: String? = "ylmz.merwusch@gmail.com"
var address: String? = "İstanbul, Turkey"

// Personal information card
print("\nPersonal Information Card:")
print("Name: \(firstName) \(lastName)")
print("Age: \(age) years old")
print("Height: \(height) meters")
print("Student Status: \(isStudent ? "Yes" : "No")")
print("Profession: \(profession)")
print("Experience: \(experienceYears) years")

print("\nContact Information:")
if let phone = phoneNumber {
    print("Phone: \(phone)")
} else {
    print("Phone: Not provided")
}

if let emailAddress = email {
    print("Email: \(emailAddress)")
} else {
    print("Email: Not provided")
}

if let userAddress = address {
    print("Address: \(userAddress)")
} else {
    print("Address: Not provided")
}





func calculator(operation: String, a: Double, b: Double) -> Double? {
    switch operation.lowercased() {
    case "add", "+":
        return a + b
    case "subtract", "-":
        return a - b
    case "multiply", "*":
        return a * b
    case "divide", "/":
        if b != 0 {
            return a / b
        } else {
            print("Error: Division by zero!")
            return nil
        }
    default:
        print("Error: Invalid operation. Use 'add', 'subtract', 'multiply', or 'divide'")
        return nil
    }
}

print("\nCalculator Function Tests:")
let num1: Double = 10.0
let num2: Double = 5.0

if let result = calculator(operation: "add", a: num1, b: num2) {
    print("\(num1) + \(num2) = \(result)")
}

if let result = calculator(operation: "subtract", a: num1, b: num2) {
    print("\(num1) - \(num2) = \(result)")
}

if let result = calculator(operation: "multiply", a: num1, b: num2) {
    print("\(num1) * \(num2) = \(result)")
}

if let result = calculator(operation: "divide", a: num1, b: num2) {
    print("\(num1) / \(num2) = \(result)")
}

if let result = calculator(operation: "divide", a: num1, b: 0) {
    print("\(num1) / 0 = \(result)")
}

print("\nArray Operations with Closures:")

let numbers = [3, 7, 1, 9, 4, 6, 2, 8, 5, 10]

print("Original array: \(numbers)")

let evenNumbers = numbers.filter { $0 % 2 == 0 }
print("Even numbers: \(evenNumbers)")

let oddNumbers = numbers.filter { $0 % 2 != 0 }
print("Odd numbers: \(oddNumbers)")

let sortedAscending = numbers.sorted { $0 < $1 }
print("Sorted ascending: \(sortedAscending)")

let sortedDescending = numbers.sorted { $0 > $1 }
print("Sorted descending: \(sortedDescending)")

let doubledNumbers = numbers.map { $0 * 2 }
print("Doubled numbers: \(doubledNumbers)")

let sum = numbers.reduce(0) { $0 + $1 }
print("Sum of all numbers: \(sum)")

let filteredAndSorted = numbers
    .filter { $0 > 5 }  // Keep only numbers greater than 5
    .sorted { $0 < $1 } // Sort in ascending order
print("Numbers > 5, sorted: \(filteredAndSorted)")