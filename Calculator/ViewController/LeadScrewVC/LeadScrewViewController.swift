//
//  LeadScrewViewController.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 3/9/25.
//

import UIKit
import Combine

class LeadScrewViewController: UIViewController {
    @IBOutlet weak var effciencyBtn: UIButton!
    @IBOutlet weak var totalMass: UITextField!
    @IBOutlet weak var externalForce: UITextField!
    @IBOutlet weak var otherMomentofInertia: UITextField!
    @IBOutlet weak var friction: UITextField!
    @IBOutlet weak var gearRatio: UITextField!
    @IBOutlet weak var titAngle: UITextField!
    @IBOutlet weak var shaftDiameter: UITextField!
    @IBOutlet weak var shaftLength: UITextField!
    @IBOutlet weak var leadScew: UITextField!
    @IBOutlet weak var velocity: UIStackView!
    @IBOutlet weak var travelAmout: UITextField!
    @IBOutlet weak var accelTime: UITextField!
    @IBOutlet weak var travelTime: UITextField!
    @IBOutlet weak var safetyFactorBtn: UIButton!
    @IBOutlet weak var caculateBtn: UIButton!
    
    @IBOutlet weak var inertiaOfLoadRessult: UITextField!
    @IBOutlet weak var momentOfLoadRessult: UITextField!
    @IBOutlet weak var motorSpeedRessult: UITextField!
    @IBOutlet weak var accelerationRessult: UITextField!
    @IBOutlet weak var scrollView: UIScrollView!
    
    
    private let viewModel = LeadScrewViewModel()
    private var cancellables = Set<AnyCancellable>()

    private let efficiencyOptions: [Double] = [0.9, 0.8, 0.7]
    private let safetyFactors: [Double]     = [1, 1.5, 2, 2.5, 3, 4, 5]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("viewDidLoad")
//        effciencyBtn.isEnabled = true
        caculateBtn.isEnabled = false
        setupTextFieldBindings()
        setupMenus()
        setupViewModelSubscriptions()
//        
////        scrollView.translatesAutoresizingMaskIntoConstraints = false
//        scrollView.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor).isActive = true
    }
    @IBAction func btnHandle(_ sender: Any) {
        viewModel.calculate()
    }
    
    // MARK: - Subscribe ViewModel → Update UI (ViewModel → View)
    private func setupViewModelSubscriptions() {
        // Bật/tắt nút Calculate
        viewModel.$isCalculateEnabled
            .receive(on: DispatchQueue.main)
            .assign(to: \.isEnabled, on: caculateBtn)
            .store(in: &cancellables)
        // Hiển thị kết quả khi có
        viewModel.$result
            .receive(on: DispatchQueue.main)
            .compactMap { $0 }
            .sink { [weak self] result in
                self?.showResult(result)
            }
            .store(in: &cancellables)
        // Hiển thị lỗi nếu có
        viewModel.$errorMessage
            .receive(on: DispatchQueue.main)
            .compactMap { $0 }
            .sink { [weak self] message in
                self?.showError(message)
            }
            .store(in: &cancellables)
    }
    // MARK: - UI Helpers
    private func showResult(_ result: ScrewCalculateResult) {
        inertiaOfLoadRessult.text = String(format: "%.2e", result.inertiaOfLoad)
        momentOfLoadRessult.text = String(format: "%.2e", result.momentOfLoad)
        motorSpeedRessult.text = "\(result.speed.rounded())"
        accelerationRessult.text = String(format: "%.2f", result.acceleration)
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Lỗi", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    // MARK: - Setup Menus
    private func setupMenus() {
        effciencyBtn.configureDynamicMenu(
            dataSource: efficiencyOptions,
            selectedValue: viewModel.efficiency
        ) { [weak self] newValue in
            self?.viewModel.efficiency = newValue
            self?.effciencyBtn.setTitle("\(newValue)", for: .normal)
        }

        safetyFactorBtn.configureDynamicMenu(
            dataSource: safetyFactors,
            selectedValue: viewModel.safetyFactor
        ) { [weak self] newValue in
            self?.viewModel.safetyFactor = newValue
            self?.safetyFactorBtn.setTitle("\(newValue)", for: .normal)
        }
    }
}

// MARK: - đăng kí textField
extension LeadScrewViewController {

    private func setupTextFieldBindings() {
        blindTextField(totalMass)              { $0.totalMassOfTableAndLoad = $1 }
        blindTextField(externalForce)          { $0.externalForce = $1 }
        blindTextField(otherMomentofInertia)   { $0.otherMomentOfInertia = $1 }
        blindTextField(friction)               { $0.frictionCoefficient = $1 }
        blindTextField(gearRatio)              { $0.gearRatio = $1 }
        blindTextField(titAngle)               { $0.tiltAngle = $1 }
        blindTextField(shaftDiameter)          { $0.shaftDiameter = $1 }
        blindTextField(shaftLength)            { $0.shaftLength = $1 }
        blindTextField(leadScew)               { $0.lead = $1 }
        blindTextField(travelAmout)            { $0.travelAmount = $1 }
        blindTextField(accelTime)              { $0.accelerationTime = $1 }
        blindTextField(travelTime)             { $0.travelTime = $1 }
        blindTextField(travelTime)             { $0.travelTime = $1 }
    }

    func blindTextField(_ textField: UITextField, update: @escaping ( inout ScrewCalculateInput, String)-> Void) {
        NotificationCenter.default
            .publisher(for: UITextField.textDidChangeNotification, object: textField)
            .compactMap { ($0.object as? UITextField)?.text ?? "" }
            .sink { [weak self] text in
                guard let self else {return}
                update(&self.viewModel.dataInput, text)
            }
            .store(in: &cancellables)
    }
}
extension LeadScrewViewController {
    func observerKeyboard(){
        scrollView.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor).isActive = true
    }
}
