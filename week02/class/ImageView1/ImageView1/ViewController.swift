import UIKit

class ViewController: UIViewController {
    var imgOn: UIImage?
    var isZoom = false

    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var imgToggle: UILabel!
    @IBOutlet weak var btnResize: UIButton!

    @IBOutlet weak var imgWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgHeightConstraint: NSLayoutConstraint!

    // 원래 크기 저장
    var originalWidth: CGFloat = 0
    var originalHeight: CGFloat = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        imgOn = UIImage(named: "logo.png")
        imgView.image = imgOn
        btnResize.setTitle("확대", for: .normal)
        imgToggle.text = "Image ON"

        originalWidth = imgWidthConstraint.constant
        originalHeight = imgHeightConstraint.constant

        imgView.contentMode = .scaleAspectFit
        imgView.clipsToBounds = true
    }

    @IBAction func btnResize(_ sender: UIButton) {
        let scale: CGFloat = 2.0

        if isZoom {
            imgWidthConstraint.constant = originalWidth
            imgHeightConstraint.constant = originalHeight
            btnResize.setTitle("확대", for: .normal)
        } else {
            // 화면을 넘지 않도록 최대 크기 제한
            let maxWidth = view.bounds.width - 40
            let maxHeight = view.bounds.height - 200

            let targetWidth = min(originalWidth * scale, maxWidth)
            let targetHeight = min(originalHeight * scale, maxHeight)

            imgWidthConstraint.constant = targetWidth
            imgHeightConstraint.constant = targetHeight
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
