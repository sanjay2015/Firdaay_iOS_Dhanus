//
//  DownloadTableViewController.swift
//  SampleApp
//
//  Created by Ashley Dsouza on 06/09/17.
//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import Foundation
//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import UIKit
import InstaPlaySDK

class DownloadTableViewController:UIViewController,UITableViewDelegate,UITableViewDataSource
{
    class func viewController(newPage:Bool = false) -> DownloadTableViewController {
        
        let mainStoryboard: UIStoryboard    = UIStoryboard(name: "Main", bundle: nil)
        let viewController          = mainStoryboard.instantiateViewController(withIdentifier: "DownloadTableViewController") as! DownloadTableViewController
        
        return viewController
    }
    
    var queue:[InstaPlayPLDownloadTask]?
    
    @IBOutlet weak var tableview: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //Download Delegate to track downloads in queue can be used in App delegate too
        InstaPlayDownloaderTaskQueue.sharedInstance.downloadDelegate = self
        
        
       //Use this function to get the amount of space left on the device
       print(InstaPlayDowloaderFileManager.getFreeDiskspace())
        
       
        //Get all tasks in queue
        queue = InstaPlayDownloaderTaskQueue.sharedInstance.getAllTasks()
        
        tableview.delegate = self
        tableview.dataSource = self
        tableview.reloadData()
    }
    
    
     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let item = queue?[indexPath.row]
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "DownloadCell", for: indexPath) as! DownloadTableViewCell
        
        cell.setupCell(url: (item?.playlistURL?.absoluteString)!, id: (item?.id)!, progress: Float((item?.progress)!), state: (item?.downloadState)!)
        
        return cell
        
    }
    
     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if queue == nil { return 0 }
        
        return (queue?.count)!
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    @IBAction func startDownload(_ sender: Any) {
        
        //Start or Resume all downloads
        InstaPlayDownloaderTaskQueue.sharedInstance.resumeAllTasks()
    }
    
    @IBAction func pauseDownload(_ sender: Any) {
        
        //Pause All downloads
        InstaPlayDownloaderTaskQueue.sharedInstance.pauseAllTasks()
    }
    
    
    func updateCellwithTask(task:InstaPlayPLDownloadTask)
    {
        guard let q = queue
            else{
                return
        }
        
        let index = q.index(where: {
            $0.id  == task.id
        })
        
        // print("Index: \(index)")
        
        let cell = tableview?.cellForRow(at: IndexPath(row: index!, section: 0)) as! DownloadTableViewCell
        
            cell.setupCell(url: (task.playlistURL?.path)!, id: (task.id), progress: Float((task.progress)), state: (task.downloadState))
       
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
         let item = queue?[indexPath.row]
        
        if item?.downloadState == .error
        {
            InstaPlayDownloaderTaskQueue.sharedInstance.retryTaskWith(id: (item?.id)!)
            tableView.reloadData()
            InstaPlayDownloaderTaskQueue.sharedInstance.resumeAllTasks()
            
        }
    }
    
    
    
    @IBAction func download1(_ sender: Any) {
        
        //Master Playlist that cannot be dowbloaded
         let error = InstaPlayDownloaderTaskQueue.sharedInstance.addToQueue(id: "59ce8sdsc5d345cf23aac0073b0", downloadURL: "http://epicon-vh.akamaihd.net/i/content/videos/EpicON_Production/2018/3/160274.mp4/master.m3u8?hdnea=st=1520422240~exp=1520423740~acl=%2F%2A~hmac=5201d162bd5ce87522ce4b9935763d560dd680f663fbc68423226b21fb79bfe4")
        
        print(error)
    }
    
    @IBAction func download2(_ sender: Any) {
        
        //Media Playlist: Small Download
        //Add media to be downloaded. id: is used to uniquely identify the download and it later be used when you need to play the video back again
        let error = InstaPlayDownloaderTaskQueue.sharedInstance.addToQueue(id: "2", downloadURL: "http://d3t8l359sev1gb.cloudfront.net/videos/2016/10/111533/video.m3u8")
        
        print(error)
    }
    @IBAction func download3(_ sender: Any) {
        //Media Playlist: Large Download
         //Add media to be downloaded. id: is used to uniquely identify the download and it later be used when you need to play the video back again
        let error = InstaPlayDownloaderTaskQueue.sharedInstance.addToQueue(id: "5", downloadURL: "https://bitdash-a.akamaihd.net/content/sintel/hls/audio/stereo/en/128kbit.m3u8")
        
        print(error)
    }
    
    @IBAction func removeDowload1FromQueue(_ sender: Any) {
        InstaPlayDownloaderTaskQueue.sharedInstance.removeTasksFromQueue(id: "3")
    }
    
    @IBAction func deleteCompletedDlonload(_ sender: Any) {
        InstaPlayDownloaderTaskQueue.sharedInstance.removeCompletedDownloadedFiles(id: "2")
    }
    
    
}


//Delegate functions to monitor downloading tasks
extension DownloadTableViewController :InstaPlayDownloaderTaskQueueDelegate
{
    //Called when a new task is added or when a task is updated on calling retryTaskWith(id: String)
    func taskAddedOrUpdated(task: InstaPlayPLDownloadTask) {
        queue = InstaPlayDownloaderTaskQueue.sharedInstance.getAllTasks()
        tableview.reloadData()
    }

    //Called when a pending task has been deleted
    func taskDeleted(task: InstaPlayPLDownloadTask) {
        queue = InstaPlayDownloaderTaskQueue.sharedInstance.getAllTasks()
        tableview.reloadData()
    }

    //Called when a task has completed
    func taskCompleted(task:InstaPlayPLDownloadTask)
    {
        updateCellwithTask(task:task)
    }
    
    //Called when a task has started to download
    func taskStarted(task:InstaPlayPLDownloadTask)
    {
        updateCellwithTask(task: task)
    }
    
  
    //Called when there is a change in download progress
    func taskProgressChanged(task:InstaPlayPLDownloadTask,progress:Float)
    {
        updateCellwithTask(task:task) 
    }
    
    
    //Called when an error occurs during download
    func taskError(task:InstaPlayPLDownloadTask)
    {
        updateCellwithTask(task:task)
        print("Error called")
    }
    
    
    //Called when a task has been paused
    func taskPaused(task: InstaPlayPLDownloadTask) {
        updateCellwithTask(task: task)
    }
    
    
}
