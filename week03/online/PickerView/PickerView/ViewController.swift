//
//  ViewController.swift
//  PickerView
//
//  Created by user on 3/17/26.
//

import UIKit

class ViewController: UIViewController,UIPickerViewDelegate,UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return PICKER_COLUME
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return imgFile.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return imgFile[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        imgView.image = imgArray[row]
        labelPicker.text = imgFile[row]
    }
    
    let MAX_NUM = 2
    let PICKER_COLUME = 1
    var imgFile = ["Group 462-2.png", "Group 574"]
    var imgArray = [UIImage?]()
    

    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var labelPicker: UILabel!
    @IBOutlet weak var pickerImage: UIPickerView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        pickerImage.delegate = self
        pickerImage.dataSource = self
        for i in 0..<MAX_NUM{
            let img = UIImage(named: imgFile[i])
            imgArray.append(img)
            
        }
        labelPicker.text = imgFile[0]
        imgView.image = imgArray[0]
    }


}

