//
//  ValamiRepository.swift
//  iosApp
//
//  Created by Benjámin Szilágyi on 2025. 11. 26..
//

import Shared


protocol ValamiRepository {
    func getValami() -> AsyncStream<[String]>
}

class ValamiRepositoryImpl: ValamiRepository {
    
    private var repo: PeopleRepository
    
    init (repo: PeopleRepository) {
        self.repo = repo
    }
    
    func getValami() -> AsyncStream<[String]> {
        repo.test().asAsyncStream()
    }
    
}
