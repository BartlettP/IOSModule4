//
//  ViewController.swift
//  IOSModule4
//
//  Created by Bartlett Powell on 11/16/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var moodSlider: UISlider!
    
    @IBOutlet weak var moodLabel: UILabel!
    
    @IBOutlet weak var savedMoodLabel: UILabel!
    
    @IBOutlet weak var datePicker:
        UIDatePicker!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        updateMoodLabel()
    }

    @IBAction func sliderValueChanged(_ sender: UISlider) {
        updateMoodLabel()
    }
    @IBAction func saveMoodTapped(_ sender: UIButton) {
        let value = Int(moodSlider.value)
        var emoji = ""
        
        if value <= 20 {
            emoji = "😢"
        } else if value <= 40 {
            emoji = "🙁"
        } else if value <= 60 {
            emoji = "😐"
        } else if value <= 80 {
            emoji = "🙂"
        } else {
            emoji = "😄"
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"
        let dateString = formatter.string(from: datePicker.date)
        savedMoodLabel.text = "On \(dateString), you felt \(emoji)"
    }
    
    func updateMoodLabel() {
        let value = Int(moodSlider.value)
        var moodText = ""
        
        if value <= 20 {
            moodText = "Very Sad 😢"
        } else if value <= 40 {
            moodText = "Sad 🙁"
        } else if value <= 60 {
            moodText = "Neutral 😐"
        } else if value <= 80 {
            moodText = "Happy 🙂"
        } else {
            moodText = "Very Happy 😄"
        }
            
            moodLabel.text = "Feeling: \(moodText)"
        }
        
    }
  
    


