//
//  LeadScrewViewModel.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 9/6/26.
//

import Foundation
import Combine
final class LeadScrewViewModel {
    
    @Published var dataInput = ScrewCalculateInput()
    @Published var efficiency: Double = 0.9
    @Published var safetyFactor: Double = 1.5
    private var dataChanged : ScrewCalculateChanged?

    // MARK: - Output (View subscribe)
    @Published private(set) var isCalculateEnabled = false
    @Published private(set) var result: ScrewCalculateResult?
    @Published private(set) var errorMessage: String?

    private let g : Double = 9.807
    private var cancellables = Set<AnyCancellable>()
    
    init(dataInpute: ScrewCalculateInput = ScrewCalculateInput(), dataChanged: ScrewCalculateChanged? = nil) {
        $dataInput
            .map { input in
                LeadScrewViewModel.allFieldsValid(input)
            }
            .removeDuplicates()
            .assign(to: &$isCalculateEnabled)
//        $isCalculateEnabled
//            .sink { value in
//                print("value :\(value)")
//            }
//            .store(in: &cancellables)
    }
    
    private static func allFieldsValid(_ input: ScrewCalculateInput) -> Bool {
        let fields = [
            input.totalMassOfTableAndLoad,
            input.externalForce,
            input.otherMomentOfInertia,
            input.frictionCoefficient,
            input.gearRatio,
            input.tiltAngle,
            input.shaftDiameter,
            input.shaftLength,
            input.lead,
            input.travelTime,
            input.travelAmount,
            input.accelerationTime
        ]
        return fields.allSatisfy {
            let trimmed = $0.trimmingCharacters(in: .whitespacesAndNewlines)
//            print("\(!trimmed.isEmpty)")
//            print("\(Double(trimmed) ?? 1.2)")
            let valid = !trimmed.isEmpty && Double(trimmed) != nil
            return valid
        }
    }
    func buildParameters() -> ScrewCalculateChanged?  {
            guard let totalMass = Double(dataInput.totalMassOfTableAndLoad),
            let externalForce = Double(dataInput.externalForce),
            let otherMoment = Double(dataInput.otherMomentOfInertia),
            let friction = Double(dataInput.frictionCoefficient),
            let gearRatio = Double(dataInput.gearRatio),
            let tiltAngle = Double(dataInput.tiltAngle),
            let shaftDiameter = Double(dataInput.shaftDiameter),
            let shaftLength = Double(dataInput.shaftLength),
            let lead = Double(dataInput.lead),
            let travelTime = Double(dataInput.travelTime),
            let travelAmount = Double(dataInput.travelAmount),
            let accelerationTime = Double(dataInput.accelerationTime)
        else {
                //thêm xử lí lỗi
                return nil
            }
        let data = ScrewCalculateChanged(totalMassOfTableAndLoad: totalMass, externalForce: externalForce, otherMomentOfInertia: otherMoment, frictionCoefficient: friction, gearRatio: gearRatio, tiltAngle: tiltAngle, shaftDiameter: shaftDiameter, shaftLength: shaftLength, lead: lead, efficiency: efficiency, safetyFactor: safetyFactor, travelTime: travelTime, travelAmount: travelAmount, accelerationTime: accelerationTime)
        return data

    }
    // MARK: - Tính moment quán tính
    func calculateJW(totalMass: Double, lead: Double) -> Double {
        
        let leadTerm = lead.meter
        
        let denominator = 2 * Double.pi
        
        let jw = totalMass * pow(leadTerm / denominator, 2)
        
        return jw
    }
    func calculateJS(shaftLength Lb: Double, shaftDiameter Db: Double) -> Double {
        
        let js = ((Double.pi)/32) * 7900 * Lb.meter * pow(Db.meter, 4)
        return js
    }
    
    func calculateJL(JW: Double, JS: Double) -> Double{
        
        let jl = JW + JS
         
        return jl
    }
    
    // MARK: - Tính tốc độ
    func calculateRequiredSpeed(travelAmout:Double, lead: Double,travelTime: Double, accelerationTime: Double) -> Double{
        
        let time = travelTime - accelerationTime - accelerationTime
        
        let velocity = travelAmout / ((accelerationTime/2) + time + (accelerationTime/2) )
        
        let vm = velocity * ( 60/lead)
        
        return vm
        
    }
    
    // MARK: - Tính gia tốc khởi động
    func calculateAcceleration(
        travelAmout S: Double,
        travelTime t: Double,
        accelerationTime t1: Double
    ) -> Double {
        let time = t-t1-t1
        let velocity = (S.meter) / ((t1/2) + time + (t1/2) )
        print("velocity: \(velocity)")

        let a = (velocity / t1)
        print("a: \(a)")

        return a
        
    }
    
    // MARK: - Tính moment xoắn
    func calculateLoadTorque(
        externalForce FA: Double,
        totalMass m: Double,
        lead PB: Double,
        frictionCoefficient μ: Double,
        efficiency η: Double,
        angle a: Double
    ) -> Double {
        
        let preLoad = (η < 0.9) ? 10.0 : 3.0
        let F = FA + (m * g * (sin(a) + (μ * cos(a))) )
        let F0 = F / preLoad
        // 3. Tính mô-men xoắn tải (TL) - Đổi PB từ mm sang mét (PB * 10^-3)
        let mainTorque = (F * PB.meter) / (2 * Double.pi * η)
        let nutTorque = (μ * F0 * PB.meter) / (2 * Double.pi)
        return mainTorque + nutTorque
        
    }
    func calculateAccelerationTorque(
        loadInertia jl: Double,
        calculateRequiredSpeed vm: Double,
        accelerationTime t1: Double
    ) -> Double {
        
        let ta = jl * (vm / (9.55 * t1))
        return ta
        
    }
    
    func calculateRequiredTorque(
        accelerationTorque tl : Double,
        loadTorque ta: Double,
        safeFactor : Double
    ) -> Double {
        
        let requiredTorque = (tl + ta) * safetyFactor
        return requiredTorque
    }
    
    // MARK: - Tính kết quả cuối
    func calculate(){
        guard let dataCalculate = buildParameters()
        else {
            // thêm xử lí lỗi
            return
        }
        let jw = calculateJW(totalMass: Double(dataCalculate.totalMassOfTableAndLoad), lead: Double(dataCalculate.lead))
        let js = calculateJS(shaftLength: dataCalculate.shaftLength, shaftDiameter: dataCalculate.shaftDiameter)
        let jl = calculateJL(JW: jw, JS: js)
        
        //tính toán tốc độ động cơ
        let motorSpeed = calculateRequiredSpeed(travelAmout: dataCalculate.travelAmount,lead: dataCalculate.lead, travelTime: dataCalculate.travelTime, accelerationTime: dataCalculate.accelerationTime)
        //Tính gia tốc:
        let acceleration = calculateAcceleration(travelAmout: dataCalculate.travelAmount, travelTime: dataCalculate.travelTime, accelerationTime: dataCalculate.accelerationTime)
        //Moment xoắn động cơ
        let accelerationTorque = calculateAccelerationTorque(loadInertia: jl, calculateRequiredSpeed: motorSpeed, accelerationTime: dataCalculate.accelerationTime)
        
        let loadTorque = calculateLoadTorque(externalForce: dataCalculate.externalForce, totalMass: dataCalculate.totalMassOfTableAndLoad, lead: dataCalculate.lead, frictionCoefficient: dataCalculate.frictionCoefficient, efficiency: efficiency, angle: dataCalculate.tiltAngle)
        
        let motorTorque = calculateRequiredTorque(accelerationTorque: accelerationTorque, loadTorque: loadTorque, safeFactor: safetyFactor)
        let finalResult = ScrewCalculateResult(inertiaOfLoad: jl, momentOfLoad: motorTorque, speed: motorSpeed, acceleration: acceleration)
        self.result = finalResult
        
    }
}
