import UIKit
import Combine

let numbers = PassthroughSubject<Int, Never>()

let squaredNumbers = numbers
    .flatMap { number in
        Just(number * number)
    }
    .sink{ value in
        print("Squared number: \(value)")
    }

numbers.send(11)
numbers.send(2)
numbers.send(3)
numbers.send(12)
