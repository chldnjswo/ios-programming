//
//  ViewController.swift
//  DatePicker
//
//  Created by user on 3/17/26.
//

import UIKit

class ViewController: UIViewController {
    let timeSelector : Selector = #selector(ViewController.updateTime)
    let interval = 1.0
    var count = 0
    @IBOutlet weak var labelSelectTime: UILabel!
    
    @IBOutlet weak var labelCurrentTime: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        Timer.scheduledTimer(timeInterval: interval, target: self, selector: timeSelector, userInfo: nil, repeats : true)
    }

    @IBAction func changeDatePicker(_ sender: UIDatePicker) {
        let datePickerView =    sender
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        labelSelectTime.text = "선택 시간 : "+formatter.string(from: datePickerView.date)
        
    }
    @objc func updateTime(){
        let date = NSDate()
        let formmtter = DateFormatter()
        formmtter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        labelCurrentTime.text = "현재 시간 : "+formmtter.string(from: date as Date)
        count+=1
        print(count)
    }
    
}

