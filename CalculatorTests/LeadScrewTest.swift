//
//  LeadScrewTest.swift
//  CalculatorTests
//
//  Created by Huu Linh Nguyen on 10/6/26.
//

import XCTest
@testable import Calculator

final class LeadScrewTest: XCTestCase {
    
    var sut: LeadScrewViewModel!
    let sutModel = ScrewCalculateChanged(totalMassOfTableAndLoad: 11, externalForce: 13, otherMomentOfInertia: 0, frictionCoefficient: 0.3, gearRatio: 1, tiltAngle: 0, shaftDiameter: 10, shaftLength: 210, lead: 12, efficiency: 0.9, safetyFactor: 2, travelTime: 2, travelAmount: 210, accelerationTime: 0.5)
    
    override func setUpWithError() throws {
        super.setUp()
        sut = LeadScrewViewModel()
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        sut = nil
        try super.tearDownWithError()
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    func testCaculateJWWithValidInput(){
        let result = sut.calculateJW(totalMass: sutModel.totalMassOfTableAndLoad, lead: sutModel.lead)
        XCTAssertEqual(result, 4.0123e-5,accuracy: 0.00001)
    }
    func testCaculateJWWithInValidInput(){
        let result = sut.calculateJW(totalMass: sutModel.totalMassOfTableAndLoad, lead: sutModel.lead)
        XCTAssertNotEqual(result, 14.0123e-5,accuracy: 0.00001)
    }
    func testCaculateJSWithValidInput(){
        let result = sut.calculateJS(shaftLength: sutModel.shaftLength, shaftDiameter: sutModel.shaftDiameter)
        XCTAssertEqual(result, 1.5512e-6,accuracy: 0.00001)
    }
    func testCaculateJSWithInValidInput(){
        let result = sut.calculateJS(shaftLength: sutModel.shaftLength, shaftDiameter: sutModel.shaftDiameter)
        XCTAssertNotEqual(result, 111.5512e-6,accuracy: 0.00001)
    }
    
    func testCalculateRequiredSpeedWithValidInput(){
        let result = sut.calculateRequiredSpeed(travelAmout: sutModel.travelAmount, lead: sutModel.lead, travelTime: sutModel.travelTime, accelerationTime: sutModel.accelerationTime)
        XCTAssertEqual(result, 1050.0,accuracy: 1)
    }
    
    func testCalculateRequiredSpeedInValidInput(){
        let result = sut.calculateRequiredSpeed(travelAmout: sutModel.travelAmount, lead: sutModel.lead, travelTime: sutModel.travelTime, accelerationTime: sutModel.accelerationTime)
        XCTAssertNotEqual(result, 201,accuracy: 1)
    }
    func testCalculateAccelerationValidInput(){
        let result = sut.calculateAcceleration(travelAmout: sutModel.travelAmount, travelTime: sutModel.travelTime, accelerationTime: sutModel.accelerationTime)
        XCTAssertEqual(result, 0.28,accuracy: 0.1)
    }

    func testCalculateAccelerationInValidInput(){
        let result = sut.calculateAcceleration(travelAmout: sutModel.travelAmount, travelTime: sutModel.travelTime, accelerationTime: sutModel.accelerationTime)
        XCTAssertNotEqual(result, 0.38,accuracy: 0.01)
    }
    func testCalculateLoadTorqueWithValidInput(){
        let result = sut.calculateLoadTorque(externalForce:sutModel.externalForce , totalMass: sutModel.totalMassOfTableAndLoad, lead: sutModel.lead, frictionCoefficient: sutModel.frictionCoefficient, efficiency: sutModel.efficiency, angle: sutModel.tiltAngle)
        XCTAssertEqual(result, 0.1058, accuracy: 0.01)
    }
    func testCalculateLoadTorqueWithInValidInput(){
        let result = sut.calculateLoadTorque(externalForce:sutModel.externalForce , totalMass: sutModel.totalMassOfTableAndLoad, lead: sutModel.lead, frictionCoefficient: sutModel.frictionCoefficient, efficiency: sutModel.efficiency, angle: sutModel.tiltAngle)
        XCTAssertNotEqual(result, 0.2058, accuracy: 0.01)
    }
    func testcalculateAccelerationTorque(){
        let jw = sut.calculateJW(totalMass: sutModel.totalMassOfTableAndLoad, lead: sutModel.lead)
        let js = sut.calculateJS(shaftLength: sutModel.shaftLength, shaftDiameter: sutModel.shaftDiameter)
        let jl = sut.calculateJL(JW: jw, JS: js)
        let vm = sut.calculateRequiredSpeed(travelAmout: sutModel.travelAmount, lead: sutModel.lead, travelTime: sutModel.travelTime, accelerationTime: sutModel.accelerationTime)
        let result = sut.calculateAccelerationTorque(loadInertia: jl, calculateRequiredSpeed: vm, accelerationTime: sutModel.accelerationTime)
        print("\(jw),\(js), \(jl), \(vm), \(result)")
        XCTAssertEqual(result, 9.1640e-3, accuracy: 0.001)
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

//    func testPerformanceExample() throws {
//        // This is an example of a performance test case.
//        self.measure {
//            // Put the code you want to measure the time of here.
//        }
//    }

}
