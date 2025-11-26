package com.bbeniful.nativeuipractice

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform