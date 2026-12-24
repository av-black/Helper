//
//  MapViewController.swift
//  Helper
//
//  Created by Алла on 23.09.2026.
//

import UIKit
import MapKit
import SnapKit

final class MapViewController: UIViewController {
    // MARK: - Private Properties
    
    private let mapViewModel: MapViewModelProtocol
    private let mapView = MKMapView()
    
    private lazy var zoomInButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        button.addTarget(
            self,
            action: #selector(zoomInAction),
            for: .touchUpInside
        )
        
        return button
    }()
    
    private lazy var zoomOutButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "minus"), for: .normal)
        button.addTarget(
            self,
            action: #selector(zoomOutAction),
            for: .touchUpInside
        )
        
        return button
    }()
    
    private lazy var userLocationButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "location.fill"), for: .normal)
        button.addTarget(
            self,
            action: #selector(userLocationAction),
            for: .touchUpInside
        )
        
        return button
    }()
    
    private lazy var buttonsStackView: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .vertical
        stack.spacing = 10
        stack.alignment = .center
        stack.distribution = .fillEqually
                
        return stack
    }()
        
    // MARK: - Init
    
    init(mapViewModel: MapViewModelProtocol) {
        self.mapViewModel = mapViewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        mapViewModel.viewDidAppear()
    }
    
    // MARK: - Public Methods
    
    @objc func zoomInAction() {
        
    }
    
    @objc func zoomOutAction() {
        
    }
    
    @objc func userLocationAction() {
        
    }
}

// MARK: - Private methods

private extension MapViewController {
    func setupViews() {
        [mapView, buttonsStackView].forEach(view.addSubview)
        
        mapView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        buttonsStackView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.trailing.equalToSuperview().inset(15)
            
        }
        
        [zoomInButton, zoomOutButton, userLocationButton].forEach {
            buttonsStackView.addArrangedSubview($0)
            $0.backgroundColor = .white
            $0.tintColor = .darkGray
            $0.layer.cornerRadius = 12
            
            $0.snp.makeConstraints { make in
                make.size.equalTo(44)
            }
        }
    }
}


