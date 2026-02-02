//
//  ViewController.swift
//  TableViewProgrammatically
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import UIKit

class MovieListVC: UIViewController {
    var objTableView: UITableView?
    var arrMovieList: [MovieModel]?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        objTableView = UITableView()
        objTableView?.dataSource = self
        objTableView?.delegate = self
        objTableView?.translatesAutoresizingMaskIntoConstraints = false
        objTableView?.register(FirstListCell.self, forCellReuseIdentifier: "FirstListCell")
        
        arrMovieList = MovieModel.MockData()
        
        if let tableView = objTableView{
            view.addSubview(tableView)
            NSLayoutConstraint.activate([
                tableView.topAnchor.constraint(equalTo: view.topAnchor),
                tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
                tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
            ])
        }
    }
}

extension MovieListVC: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrMovieList?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "FirstListCell") as! FirstListCell
        if let selectedMovie = arrMovieList?[indexPath.row]{
            cell.sendData(movie: selectedMovie)
        }
        
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = MovieDescriptionVC()
        if let selectedMovie = arrMovieList?[indexPath.row]{
            vc.movieSelected = selectedMovie
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
