package com.bbeniful.nativeuipractice.repository

import com.bbeniful.nativeuipractice.util.CommonFlow
import com.bbeniful.nativeuipractice.util.asCommonFlow
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.flow
import kotlinx.coroutines.flow.flowOf

class PeopleRepository {

    fun getPeople(): CommonFlow<List<String>> {
        return flowOf(listOf("Alice", "Bob", "Charlie", "Diana")).asCommonFlow()
    }

    fun getPeopleComplex(): CommonFlow<List<Person>> {
        return flow {
            emit(listOf(
                Person("Alice", 30),
                Person("Bob", 25),
                Person("Charlie", 35)
            ))

            delay(3000)

            emit(listOf(
                Person("Diana", 28),
                Person("Eve", 22),
                Person("Frank", 40)
            ))
        }.asCommonFlow()
    }
}

data class Person(val name: String, val age: Int)
