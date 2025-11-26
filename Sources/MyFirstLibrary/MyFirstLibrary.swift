// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

// Acess Level을 선언할 때 낮은 Level을 기반으로 선언할 수 없다
public struct Person {
    public let name: String
    public let age: Int

    public init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}

public extension Date {
    var year: Int {
        return Calendar.current.component(.year, from: Date())
    }
}

/* public struct Point {
    public let x: Double
    public let y: Double
}

fileprivate struct Size {
    let width: Double // internal이긴 하나 struct가 fileprivate라 그걸로 바뀜
    let height: Double
}

fileprivate func doSomething(with point: Point) -> Size {
    return Size(width: 0, height: 0)
} */


// Access Control KeyWord
// 기준 범위: 선언 내부, 소스 파일, 모듈


// 모듈 > 빌드할 코드 집합, 타깃이라고 생각하면 됨
// 개별적으로 인식 할 수 있는 요소 > 심볼

// 모듈을 사용하는 이유
// 1. 이름 충돌, 네임스페이스
// 2. Access Control
// 3. 코드 분리

// Access Level
// open: 모듈 외부에 접근 가능. 서브 클래싱 O, 오버라이딩 O, 클래스 전용
// public: 모듈 외부에서 접근 가능. 서브 클래싱 X, 오버라이딩 X, 대부분 타입과 멤버에 적용가능
// internal: 모듈 내부에서만 접근 가능 -> 기본값임
// fileprivate: 동일한 파일 내부에서만 접근 가능!
// private: 동일한 타입 내부에서만 접근 가능
