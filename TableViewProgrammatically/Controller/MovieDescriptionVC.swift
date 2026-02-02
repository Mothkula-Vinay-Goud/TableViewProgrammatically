//
//  MovieDescriptionVCViewController.swift
//  TableViewProgrammatically
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import UIKit

class MovieDescriptionVC: UIViewController {
    
    var movieName: UILabel?
    var movieImage: UIImageView?
    var movieDescription:UILabel?
    var movieRating: UILabel?
    var movieReleaseDate: UILabel?
    
    var movieSelected: MovieModel?
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        // Do any additional setup after loading the view.
        movieName = UILabel()
        
        movieImage = UIImageView()
        movieDescription = UILabel()
        movieDescription?.textAlignment = .center
        movieDescription?.numberOfLines = 0
        movieRating = UILabel()
        movieReleaseDate = UILabel()
        
        
        movieName?.translatesAutoresizingMaskIntoConstraints = false
        movieImage?.translatesAutoresizingMaskIntoConstraints = false
        movieRating?.translatesAutoresizingMaskIntoConstraints = false
        movieReleaseDate?.translatesAutoresizingMaskIntoConstraints = false
        movieDescription?.translatesAutoresizingMaskIntoConstraints = false
        appendData()
        
        if let movieName = movieName, let movieImage = movieImage, let movieDescription = movieDescription, let movieRating = movieRating, let movieReleaseDate = movieReleaseDate {
            view.addSubview(movieName)
            view.addSubview(movieImage)
            view.addSubview(movieDescription)
            view.addSubview(movieRating)
            view.addSubview(movieReleaseDate)
            
            NSLayoutConstraint.activate([
                movieImage.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
                movieImage.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                movieImage.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                movieImage.heightAnchor.constraint(equalToConstant: 300),
                
                movieName.topAnchor.constraint(equalTo: movieImage.bottomAnchor, constant: 20),
                movieName.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                movieName.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                
                movieDescription.topAnchor.constraint(equalTo: movieName.bottomAnchor, constant: 20),
                movieDescription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                movieDescription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                
                movieRating.topAnchor.constraint(equalTo: movieDescription.bottomAnchor, constant: 20),
                movieRating.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                movieRating.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                
                movieReleaseDate.topAnchor.constraint(equalTo: movieRating.bottomAnchor, constant: 20),
                movieReleaseDate.leadingAnchor.constraint(equalTo:view.leadingAnchor, constant: 20),
                movieReleaseDate.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                
                ])
                
        }
        func appendData(){
            movieImage?.image = UIImage(named: movieSelected?.imageView ?? "" )
            movieName?.text = movieSelected?.title
            movieDescription?.text = movieSelected?.description
            movieRating?.text = "Rating: \(movieSelected?.rating ?? "")"
            movieReleaseDate?.text = "Release Date: \(movieSelected?.year ?? 0000)"
        }
        
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
