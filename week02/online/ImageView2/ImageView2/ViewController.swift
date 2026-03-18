//
//  ViewController.swift
//  ImageView2
//
//  Created by user on 3/17/26.
//
import UIKit

class ViewController: UIViewController {

    var imgOn: UIImage?
    var isZoom = false

    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var imgToggle: UILabel!
    @IBOutlet weak var btnResize: UIButton!

    @IBOutlet weak var widthConstraint: NSLayoutConstraint!
    @IBOutlet weak var heightConstraint: NSLayoutConstraint!

    var originalWidth: CGFloat = 0
    var originalHeight: CGFloat = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        imgOn = UIImage(named: "logo.png")
        imgView.image = imgOn
        imgToggle.text = "Image ON"
        btnResize.setTitle("확대", for: .normal)

        // 원래 크기 저장
        originalWidth = widthConstraint.constant
        originalHeight = heightConstraint.constant

        imgView.contentMode = .scaleAspectFit
        imgView.clipsToBounds = true
    }

    @IBAction func btnResize(_ sender: UIButton) {
        let scale: CGFloat = 2.0

        if isZoom {
            // 원래 크기로 복귀
            widthConstraint.constant = originalWidth
            heightConstraint.constant = originalHeight
            btnResize.setTitle("확대", for: .normal)
        } else {
            // 확대
            var newWidth = originalWidth * scale
            var newHeight = originalHeight * scale

            // 화면 밖으로 안 나가게 제한
            let margin: CGFloat = 20
            let maxWidth = view.bounds.width - margin * 2
            let maxHeight = view.bounds.height - margin * 2

            newWidth = min(newWidth, maxWidth)
            newHeight = min(newHeight, maxHeight)

            widthConstraint.constant = newWidth
            heightConstraint.constant = newHeight

            btnResize.setTitle("축소", for: .normal)
        }

        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }

        isZoom.toggle()
    }

    @IBAction func switchOnOff(_ sender: UISwitch) {
        if sender.isOn {
            imgView.image = imgOn
            imgToggle.text = "Image ON"
        } else {
            imgView.image = nil
            imgToggle.text = "Image OFF"
        }
    }
}
