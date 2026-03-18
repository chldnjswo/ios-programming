//
//  ViewController.swift
//  HelloWorld
//
//  Created by user on 3/10/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var labelHello: UILabel!
    @IBOutlet weak var textField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func btnClick(_ sender: UIButton) {
        labelHello.text = "Hello"+textField.text!
    }
    
}

