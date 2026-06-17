//
//  CaculateModel.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 25/8/25.
//

import Foundation
import UIKit

enum MainSection: Int, CaseIterable {
    case motorCaculator,
         mechanicalCalculator,
         pneumaticCculator,
         otherCaculator
    var title: String {
        switch self {
        case .motorCaculator:
            return "Motor Calculator"
        case .mechanicalCalculator:
            return "Mechanical Calculator"
        case .pneumaticCculator:
            return "Pneumatic Calculator"
        case .otherCaculator:
            return "Other alculator"
        }
    }
}
struct SubItem: Hashable {
    let id = UUID()        // 🔑 Mỗi SubItem có UUID riêng
    let title: String
    let iconImage: UIImage
    let label: String

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)   // Hash dựa vào id duy nhất
    }

    static func == (lhs: SubItem, rhs: SubItem) -> Bool {
        return lhs.id == rhs.id
    }
}

let defaultSublabel = "Click to caculate"
let otherSublabel = "Under Development"
let defaultImage = UIImage(systemName: "photo")!

let sectionData: [MainSection: [SubItem]] = [
    .motorCaculator:[
        SubItem(title: "Ball/Lead Screw", iconImage: UIImage(named: "Lead Screw") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Index Table", iconImage: UIImage(named: "Index Table") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Belt Actuator", iconImage: UIImage(named: "Timing Belt") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Arm Sizing", iconImage: UIImage(named: "Arm Sizing") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Door Sizing", iconImage: UIImage(named: "Door Sizing") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Belt Conveyor", iconImage: UIImage(named: "Belt Conveyor") ?? defaultImage, label: defaultSublabel)
    ],
    .mechanicalCalculator:[
        SubItem(title: "Coupling Calculator", iconImage: UIImage(named: "Coupling") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "LM Guide Calculator", iconImage: UIImage(named: "LM Guide") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Timing belt Selector", iconImage: UIImage(named: "Timing belt") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Gear Transmission", iconImage: UIImage(named: "Gear Transmission") ?? defaultImage, label: defaultSublabel),
        SubItem(title: "Bearing Selector", iconImage: UIImage(named: "Bearing Selector") ?? defaultImage, label: defaultSublabel)
    ],
]
