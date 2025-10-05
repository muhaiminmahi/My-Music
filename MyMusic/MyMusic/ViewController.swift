//
//  ViewController.swift
//  MyMusic
//
//  Created by Mahi on 5/10/25.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var table: UITableView!
    
    var songs = [Song]()
    override func viewDidLoad() {
        super.viewDidLoad()
        configureSongs()
        table.dataSource = self
        table.delegate = self
    }

    func configureSongs(){
        songs.append(Song(name: "Believer", albumName: "Evolve (2017)", artistName: "Imagine Dragons", imageName: "cover1", trackName: "song1"))
        songs.append(Song(name: "Unstoppabele", albumName: "This Is Acting (2016)", artistName: "Sia", imageName: "cover2", trackName: "song2"))
        songs.append(Song(name: "Believer", albumName: "Evolve (2017)", artistName: "Imagine Dragons", imageName: "cover1", trackName: "song1"))
        songs.append(Song(name: "Unstoppabele", albumName: "This Is Acting (2016)", artistName: "Sia", imageName: "cover2", trackName: "song2"))
        songs.append(Song(name: "Believer", albumName: "Evolve (2017)", artistName: "Imagine Dragons", imageName: "cover1", trackName: "song1"))
        songs.append(Song(name: "Unstoppabele", albumName: "This Is Acting (2016)", artistName: "Sia", imageName: "cover2", trackName: "song2"))
        songs.append(Song(name: "Believer", albumName: "Evolve (2017)", artistName: "Imagine Dragons", imageName: "cover1", trackName: "song1"))
        songs.append(Song(name: "Unstoppabele", albumName: "This Is Acting (2016)", artistName: "Sia", imageName: "cover2", trackName: "song2"))
        songs.append(Song(name: "Believer", albumName: "Evolve (2017)", artistName: "Imagine Dragons", imageName: "cover1", trackName: "song1"))
        songs.append(Song(name: "Unstoppabele", albumName: "This Is Acting (2016)", artistName: "Sia", imageName: "cover2", trackName: "song2"))
        songs.append(Song(name: "Believer", albumName: "Evolve (2017)", artistName: "Imagine Dragons", imageName: "cover1", trackName: "song1"))
        songs.append(Song(name: "Unstoppabele", albumName: "This Is Acting (2016)", artistName: "Sia", imageName: "cover2", trackName: "song2"))
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return songs.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let song = songs[indexPath.row]
        cell.textLabel?.text = song.name
        cell.detailTextLabel?.text = song.albumName
        cell.imageView?.image = UIImage(named: song.imageName)
        cell.textLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        cell.detailTextLabel?.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        cell.accessoryType = .disclosureIndicator
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let position = indexPath.row
        guard let vc = storyboard?.instantiateViewController(withIdentifier: "player") as? PlayerViewController else {
            return
        }
        
        vc.songs = songs
        vc.position = position
        present(vc, animated: true)
    }
}

struct Song {
    let name: String
    let albumName: String
    let artistName: String
    let imageName: String
    let trackName: String
}
