//
//  FirstListCell.swift
//  TableViewProgrammatically
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import UIKit

class FirstListCell: UITableViewCell {
    
    var firstMovieName: UILabel?
    var firstMovieScore: UILabel?
    var firstMovieYear: UILabel?
    var firstMovieImage: UIImageView?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
            super.init(style: style, reuseIdentifier: reuseIdentifier)
        // Initialization code
        
        firstMovieName = UILabel()
        firstMovieName?.textAlignment = .center
        firstMovieName?.translatesAutoresizingMaskIntoConstraints = false
        firstMovieScore = UILabel()
        firstMovieScore?.textAlignment = .center

        firstMovieScore?.translatesAutoresizingMaskIntoConstraints = false
        firstMovieYear = UILabel()
        firstMovieYear?.textAlignment = .center

        firstMovieYear?.translatesAutoresizingMaskIntoConstraints = false
        firstMovieImage = UIImageView()
        
        firstMovieImage?.translatesAutoresizingMaskIntoConstraints = false
        
        if let firstMovieName = firstMovieName, let firstMovieScore = firstMovieScore, let firstMovieYear = firstMovieYear, let firstMovieImage = firstMovieImage {
            contentView.addSubview(firstMovieName)
            contentView.addSubview(firstMovieScore)
            contentView.addSubview(firstMovieYear)
            contentView.addSubview(firstMovieImage)
            
            NSLayoutConstraint.activate([

                // Image
                firstMovieImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
                firstMovieImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
                firstMovieImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
                firstMovieImage.widthAnchor.constraint(equalToConstant: 120),
                firstMovieImage.heightAnchor.constraint(equalToConstant: 120),

                // Movie name
                firstMovieName.leadingAnchor.constraint(equalTo: firstMovieImage.trailingAnchor, constant: 10),
                firstMovieName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
                firstMovieName.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),

                // Score
                firstMovieScore.leadingAnchor.constraint(equalTo: firstMovieImage.trailingAnchor, constant: 10),
                firstMovieScore.topAnchor.constraint(equalTo: firstMovieName.bottomAnchor, constant: 15),
                firstMovieScore.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),

                // Year
                firstMovieYear.leadingAnchor.constraint(equalTo: firstMovieImage.trailingAnchor, constant: 10),
                firstMovieYear.topAnchor.constraint(equalTo: firstMovieScore.bottomAnchor, constant: 5),
                firstMovieYear.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
                firstMovieYear.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10)
            ])

        }
        
        
        
        
    }
    required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
    func sendData(movie: MovieModel){
        firstMovieName?.text = movie.title
        firstMovieYear?.text = "\(movie.year)"
        firstMovieScore?.text = "\(movie.score)"
        firstMovieImage?.image = UIImage(named: movie.imageView)
        
    }

    

}
