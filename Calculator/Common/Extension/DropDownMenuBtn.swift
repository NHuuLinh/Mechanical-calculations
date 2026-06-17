//
//  DropDownMenuBtn.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 9/6/26.
//

import Foundation
import UIKit

extension UIButton {
    
    /// Cấu hình nhanh UIMenu cho Button từ một mảng dữ liệu bất kỳ.
    /// - Parameters:
    ///   - dataSource: Mảng dữ liệu đầu vào (Hỗ trợ Int, Double, String, hoặc Custom Object có Equatable).
    ///   - selectedValue: Giá trị hiện tại đang được chọn.
    ///   - menuTitle: Tiêu đề hiển thị phía trên Menu.
    ///   - onSelect: Closure trả về giá trị mới khi người dùng click chọn.
    func configureDynamicMenu<T: Equatable>(
        dataSource: [T],
        selectedValue: T,
        menuTitle: String = "",
        onSelect: @escaping (T) -> Void
    ) {
        let actions = dataSource.map { value in
            UIAction(title: "\(value)", state: value == selectedValue ? .on : .off) { [weak self] _ in
                guard let self = self else { return }
                
                // 1. Trả giá trị về cho nơi gọi xử lý
                onSelect(value)
                
                // 2. Tự cập nhật title cho chính nó (Button)
                self.setTitle("\(value)", for: .normal)
                
                // 3. Đệ quy lại chính nó để cập nhật dấu tick (.on/.off)
                self.configureDynamicMenu(
                    dataSource: dataSource,
                    selectedValue: value,
                    menuTitle: menuTitle,
                    onSelect: onSelect
                )
            }
        }
        
        self.menu = UIMenu(title: menuTitle, children: actions)
        self.showsMenuAsPrimaryAction = true
    }
}
