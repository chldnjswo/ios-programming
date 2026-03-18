//
//  ViewController.swift
//  HelloWorld1
//
//  Created by user on 3/11/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var textName: UITextField!
    @IBOutlet weak var labelHello: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func btnClick(_ sender: Any) {
        labelHello.text = "Hello, " + textName.text!
    }
    
}

