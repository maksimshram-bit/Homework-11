import UIKit
import SnapKit

class ViewController: UIViewController {
    
    private let taskLabel: UILabel = {
        let label = UILabel()
        label.text = "170 - 40 = 130"
        label.textColor = .white
        label.alpha = 0.8
        label.font = .systemFont(ofSize: 20, weight: .light)
        return label
    }()
    
    private let resultLabel: UILabel = {
        let label = UILabel()
        label.text = "130"
        label.textColor = .white
        label.font = .systemFont(ofSize: 90, weight: .light)
        return label
    }()
    
    private let calculateStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.alignment = .center
        stackView.spacing = 10
        return stackView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .black
        view.addSubview(taskLabel)
        view.addSubview(resultLabel)
        view.addSubview(calculateStackView)
        
        setupButtons()
        
        taskLabel.snp.makeConstraints { make in
            make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(210)
            make.trailing.equalTo(self.view.safeAreaLayoutGuide.snp.trailing).inset(15)
        }
        
        resultLabel.snp.makeConstraints { make in
            make.top.equalTo(taskLabel.snp.bottom).offset(15)
            make.trailing.equalTo(self.view.safeAreaLayoutGuide.snp.trailing).inset(25)
            make.height.equalTo(80)
        }
        
        calculateStackView.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(20)
            make.bottom.equalTo(self.view.safeAreaLayoutGuide).inset(45)
        }
    }
    
    private func setupButtons() {
        let buttons: [[String]] =
        [
            ["⌫", "AC", "%", "÷"],
            ["7", "8", "9", "×"],
            ["4", "5", "6", "-"],
            ["1", "2", "3", "+"],
            ["+/-", "0", ",", "="]
        ]
        
        for row in buttons {
            let rowStackView = UIStackView()
            rowStackView.axis = .horizontal
            rowStackView.distribution = .fill
            rowStackView.spacing = 20
           
            for title in row {
                let button = createButtons(title: title)
                    rowStackView.addArrangedSubview(button)
            }
            
            calculateStackView.addArrangedSubview(rowStackView)
            
        }
    }
    
    private func createButtons(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 36, weight: .medium)
        if ["÷", "×", "-", "+", "="].contains(title) {
            button.backgroundColor = .orange
        } else if ["⌫", "AC", "%"].contains(title) {
            button.backgroundColor = .lightGray
        } else {
            button.backgroundColor = .darkGray
        }
        button.snp.makeConstraints { make in
            make.width.height.equalTo(80)
        }
        button.clipsToBounds = true
        button.layer.cornerRadius = 40
        return button
        }
    }

