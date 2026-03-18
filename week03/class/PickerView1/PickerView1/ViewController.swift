//
//  ViewController.swift
//  PickerView1
//
//  Created by user on 3/18/26.
//

import UIKit

class ViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    let MAX_NUM = 2
    let PICKER_COLUME = 1
    var imgFileName = ["Group 462-2.png", "Group 574.png"]
    var imgArray = [UIImage?]()
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return PICKER_COLUME
        
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        
        return imgFileName.count
        
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return imgFileName[row]
        
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int){
        labelPicker.text = imgFileName[row]
        imgView.image = imgArray[row]
        
    }
    
    
    

    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var labelPicker: UILabel!
    @IBOutlet weak var pickerImg: UIPickerView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        for i in 0..<MAX_NUM {
            let image = UIImage(named : imgFileName[i])
            imgArray.append(image)
        }
        labelPicker.text = imgFileName[0]
        imgView.image = imgArray[0]
    }


}

