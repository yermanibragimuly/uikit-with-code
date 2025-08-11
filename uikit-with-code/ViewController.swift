//
//  ViewController.swift
//  uikit-with-code
//
//  Created by Yerman Ibragimuly on 11.08.2025.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    lazy var TextField: UITextField = {
        let textfield = UITextField()
        textfield.borderStyle = .roundedRect
        textfield.keyboardType = .numberPad
        return textfield
    }()
    
    lazy var TextField2: UITextField = {
        let textfield = UITextField()
        textfield.borderStyle = .roundedRect
        textfield.keyboardType = .numberPad
        return textfield
    }()
    
    lazy var Label: UILabel = {
        let label = UILabel()
        label.text = "0"
        label.font = .systemFont(ofSize: 20)
        label.textAlignment = .center
        return label
    }()
    
    lazy var PlusButton: UIButton = {
        let button = UIButton()
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .black
        return button
        
    }()
    
    lazy var MinusButton: UIButton = {
        let button = UIButton()
        button.setTitle("-", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .black
        return button
        
    }()
    
    lazy var MultiplyButton: UIButton = {
        let button = UIButton()
        button.setTitle("*", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .black
        return button
        
    }()
    
    lazy var DivideButton: UIButton = {
        let button = UIButton()
        button.setTitle("÷", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .black
        return button
        
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        view.addSubview(TextField)
        view.addSubview(TextField2)
        view.addSubview(Label)
        view.addSubview(PlusButton)
        view.addSubview(MinusButton)
        view.addSubview(MultiplyButton)
        view.addSubview(DivideButton)
        Label.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(100)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        TextField.snp.makeConstraints { make in
            make.top.equalTo(Label.safeAreaLayoutGuide).offset(100)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        TextField2.snp.makeConstraints { make in
            make.top.equalTo(TextField.safeAreaLayoutGuide).offset(100)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        PlusButton.snp.makeConstraints { make in
            make.top.equalTo(TextField2.safeAreaLayoutGuide).offset(100)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        PlusButton.addTarget(self, action: #selector(plus), for: .touchUpInside)
        
        MinusButton.snp.makeConstraints { make in
            make.top.equalTo(PlusButton.safeAreaLayoutGuide).offset(50)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        MinusButton.addTarget(self, action: #selector(minus), for: .touchUpInside)
        
        MultiplyButton.snp.makeConstraints { make in
            make.top.equalTo(MinusButton.safeAreaLayoutGuide).offset(50)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        MultiplyButton.addTarget(self, action: #selector(multiply), for: .touchUpInside)
        
        DivideButton.snp.makeConstraints { make in
            make.top.equalTo(MultiplyButton.safeAreaLayoutGuide).offset(50)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        DivideButton.addTarget(self, action: #selector(divide), for: .touchUpInside)
    }
    
    @objc func plus() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! + Int(b)!
        Label.text = String(sum)
    }
    
    @objc func minus() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! - Int(b)!
        Label.text = String(sum)
    }
    
    @objc func multiply() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! * Int(b)!
        Label.text = String(sum)
    }
    
    @objc func divide() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! / Int(b)!
        Label.text = String(sum)
    }


}

