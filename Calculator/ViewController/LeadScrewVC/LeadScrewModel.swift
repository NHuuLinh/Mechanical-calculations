//
//  LeadScrewModel.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 10/6/26.
//

import Foundation
import Foundation

struct ScrewCalculateInput {
    // MARK: - 1. Tải trọng & Lực lượng (Top Left)
    /// Khối lượng bàn máy và tải trọng (Kg)
    var totalMassOfTableAndLoad = ""

    /// Ngoại lực tác dụng (N)
    var externalForce = ""
    /// Momen quán tính khác (Kg.m2)
    var otherMomentOfInertia = ""
    /// Hệ số ma sát của bề mặt trượt
    var frictionCoefficient = ""
    /// Tỷ số truyền (Gear ratio)
    var gearRatio = ""
    /// Góc nghiêng (Tilt Angle) (độ - deg)
    var tiltAngle = ""
    
    // MARK: - 2. Thông số Trục vít (Bottom Left)
    /// Đường kính trục (mm)
    var shaftDiameter = ""
    /// Chiều dài trục (mm)
    var shaftLength = ""
    /// Bước răng / Bước ren (Lead) (mm)
    var lead = ""
    /// Hiệu suất (Efficiency)
//    var efficiency: String? = ""
    /// Lực căng ban đầu (Preload) (N)
//    var preload: String?
    /// Hệ số an toàn (Safety factor)
    var safetyFactor = 1
    
    // MARK: - 3. Đồ thị Chuyển động (Top Right)
    /// Thời gian di chuyển tổng cộng (Travel Time) (sec)
    var travelTime = ""
    /// Khoảng cách di chuyển (Travel Amount) (mm)
    var travelAmount = ""
    /// Thời gian gia tốc (Acceleration time - ta) (sec)
    var accelerationTime = ""
    /// Thời gian giảm tốc (Deceleration time - td) (sec)
//    var decelerationTime: String?
    
//    // MARK: - 4. Thông số Động cơ (Motor parameters)
//    /// Lựa chọn tính toán theo Momen đầu ra động cơ (true) hay Momen đầu ra hộp số (false)
//    var isMotorOutputMoment: Bool = true
//    /// Quán tính của động cơ (Inertia of Motor) (Kg.m2)
//    var inertiaOfMotor: Double = 0.0000062
//    /// Momen động cơ (Motor moment) (Nm)
//    var motorMoment: Double = 0.32
//    /// Tốc độ động cơ (Motor speed) (r/min)
//    var motorSpeed: Double = 3000.0
//    /// Tỉ số quán tính (Inertia ratio)
//    var inertiaRatio: Double = 5.0
}
struct ScrewCalculateChanged {
    // MARK: - 1. Tải trọng & Lực lượng (Top Left)
    /// Khối lượng bàn máy và tải trọng (Kg)
    var totalMassOfTableAndLoad: Double
    /// Ngoại lực tác dụng (N)
    var externalForce: Double
    /// Momen quán tính khác (Kg.m2)
    var otherMomentOfInertia: Double
    /// Hệ số ma sát của bề mặt trượt
    var frictionCoefficient: Double
    /// Tỷ số truyền (Gear ratio)
    var gearRatio: Double
    /// Góc nghiêng (Tilt Angle) (độ - deg)
    var tiltAngle: Double
    
    // MARK: - 2. Thông số Trục vít (Bottom Left)
    /// Đường kính trục (mm)
    var shaftDiameter: Double
    /// Chiều dài trục (mm)
    var shaftLength: Double
    /// Bước răng / Bước ren (Lead) (mm)
    var lead: Double
    /// Hiệu suất (Efficiency)
    var efficiency: Double
    /// Lực căng ban đầu (Preload) (N)
//    var preload: Double
    /// Hệ số an toàn (Safety factor)
    var safetyFactor: Double
    
    // MARK: - 3. Đồ thị Chuyển động (Top Right)
    /// Thời gian di chuyển tổng cộng (Travel Time) (sec)
    var travelTime: Double
    /// Khoảng cách di chuyển (Travel Amount) (mm)
    var travelAmount: Double
    /// Thời gian gia tốc (Acceleration time - ta) (sec)
    var accelerationTime: Double
    /// Thời gian giảm tốc (Deceleration time - td) (sec)
//    var decelerationTime: Double
    
//    // MARK: - 4. Thông số Động cơ (Motor parameters)
//    /// Lựa chọn tính toán theo Momen đầu ra động cơ (true) hay Momen đầu ra hộp số (false)
//    var isMotorOutputMoment: Bool = true
//    /// Quán tính của động cơ (Inertia of Motor) (Kg.m2)
//    var inertiaOfMotor: Double = 0.0000062
//    /// Momen động cơ (Motor moment) (Nm)
//    var motorMoment: Double = 0.32
//    /// Tốc độ động cơ (Motor speed) (r/min)
//    var motorSpeed: Double = 3000.0
//    /// Tỉ số quán tính (Inertia ratio)
//    var inertiaRatio: Double = 5.0
}

// MARK: - 5. Kết quả tính toán (Result - Bottom Right)
struct ScrewCalculateResult {
    /// Quán tính của tải (Inertia of Load) (Kg.m2)
    var inertiaOfLoad: Double
    /// Momen của tải (Moment of Load) (Nm)
    var momentOfLoad: Double
    /// Tốc độ (Speed) (mm/s)
    var speed: Double
    /// Gia tốc (Acceleration) (m/s2)
    var acceleration: Double
}
