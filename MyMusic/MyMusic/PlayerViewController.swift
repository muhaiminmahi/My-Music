//
//  PlayerViewController.swift
//  MyMusic
//
//  Created by Mahi on 5/10/25.
//

import UIKit
import AVFoundation

class PlayerViewController: UIViewController {

    @IBOutlet weak var holder: UIView!
    
    var player : AVAudioPlayer?
    
    private let albumImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let songNameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.numberOfLines = 0
        return label
    }()
    
    private let artistNameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.numberOfLines = 0
        return label
    }()
    
    private let albumNameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.numberOfLines = 0
        return label
    }()
    let playPauseBtn = UIButton()
    
    public var position: Int = 0
    public var songs : [Song] = []
    override func viewDidLoad() {
        
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if holder.subviews.count == 0 {
            configure()
        }
    }
    func configure(){
        let song = songs[position]
        let urlString = Bundle.main.path(forResource: song.trackName, ofType: "mp3")
        
        do {
            try AVAudioSession.sharedInstance().setMode(.default)
            try AVAudioSession.sharedInstance().setActive(true, options: .notifyOthersOnDeactivation)
            
            guard let urlString = urlString else {
                print("Url is nil")
                return
            }
            
            player = try AVAudioPlayer(contentsOf: URL(string: urlString)!)
            guard let player = player else {
                print("Player is nil")
                return
            }
            
            player.volume = 0.5
            player.play()
        }
        catch {
            print ("Error Occured")
        }
        
        albumImageView.frame = CGRect(x: 10,
                                      y: 10,
                                      width: holder.frame.size.width - 20,
                                      height: holder.frame.size.width - 20)
        songNameLabel.frame = CGRect(x: 10,
                                     y: albumImageView.frame.size.height + 10,
                                      width: holder.frame.size.width - 20,
                                      height: 70)
        albumNameLabel.frame = CGRect(x: 10,
                                      y: albumImageView.frame.size.height + 80,
                                      width: holder.frame.size.width - 20,
                                      height: 70)
        artistNameLabel.frame = CGRect(x: 10,
                                      y: albumImageView.frame.size.height + 150,
                                      width: holder.frame.size.width - 20,
                                      height: 70)
        
        songNameLabel . text = song.name
        albumNameLabel.text = song.albumName
        artistNameLabel.text = song.artistName
        albumImageView.image = UIImage(named:  song.imageName)
        holder.addSubview(albumImageView)
        holder.addSubview(songNameLabel)
        holder.addSubview(albumNameLabel)
        holder.addSubview(artistNameLabel)
        
       
        let nextBtn = UIButton()
        let backBtn = UIButton()
        
        let yPosition = artistNameLabel.frame.origin.y + 70 + 20
        let size: CGFloat = 80
        playPauseBtn.frame = CGRect(x: (holder.frame.size.width - size) / 2.0, y: yPosition, width: size, height: size)
        nextBtn.frame = CGRect(x: holder.frame.size.width - size - 20, y: yPosition, width: size, height: size)
        backBtn.frame = CGRect(x: 20, y: yPosition, width: size, height: size)
        
        playPauseBtn.addTarget(self, action: #selector(didTapPlayPauseBtn), for: .touchUpInside)
        backBtn.addTarget(self, action: #selector(didTapBackBtn), for: .touchUpInside)
        nextBtn.addTarget(self, action: #selector(didTapNextBtn), for: .touchUpInside)
        
        playPauseBtn.setBackgroundImage(UIImage(systemName: "pause.fill"), for: .normal)
        backBtn.setBackgroundImage(UIImage(systemName: "backward.fill"), for: .normal)
        nextBtn.setBackgroundImage(UIImage(systemName: "forward.fill"), for: .normal)
        
        playPauseBtn.tintColor = .black
        backBtn.tintColor = .black
        nextBtn.tintColor = .black
        
        holder.addSubview(playPauseBtn)
        holder.addSubview(backBtn)
        holder.addSubview(nextBtn)
        
        let slider = UISlider(frame: CGRect(x: 20, y: holder.frame.size.height - 60, width: holder.frame.size.width - 40, height: 50))
        slider.tintColor = .red
        slider.value = 0.5
        slider.addTarget(self, action: #selector(didSlideSlider(_:)), for: .valueChanged)
        holder.addSubview(slider)
    }
    
    @objc func didSlideSlider(_ slider: UISlider){
        let value = slider.value
        player?.volume = value
    }
    
    @objc func didTapBackBtn() {
        if position > 0 {
            position = position - 1
            player?.stop()
            
            for subview in holder.subviews{
                subview.removeFromSuperview()
            }
            configure()
        }
    }
    
    @objc func didTapNextBtn (){
        if position < (songs.count - 1) {
            position = position + 1
            player?.stop()
            
            for subview in holder.subviews{
                subview.removeFromSuperview()
            }
            configure()
        }
    }
    
    @objc func didTapPlayPauseBtn() {
        if player?.isPlaying == true {
            player?.pause()
            playPauseBtn.setBackgroundImage(UIImage(systemName: "play.fill"), for: .normal)
            
            UIView.animate(withDuration: 0.2, animations: {
                self.albumImageView.frame = CGRect(x: 30, y: 30, width: self.holder.frame.size.width - 60, height: self.holder.frame.size.width - 60)
            })
        }
        else {
            player?.play()
            playPauseBtn.setBackgroundImage(UIImage(systemName: "pause.fill"), for: .normal)
            
            UIView.animate(withDuration: 0.2, animations: {
                self.albumImageView.frame = CGRect(x: 10, y: 10, width: self.holder.frame.size.width - 20, height: self.holder.frame.size.width - 20)
            })
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if let player = player {
            player.stop()
        }
    }
}
