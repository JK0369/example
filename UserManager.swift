import Foundation

// 유저 모델
struct User {
    var id: Int
    var name: String
    var email: String
    var age: Int
    var password: String  // 평문 비밀번호 저장
}

class UserManager {
    var users: [User] = []
    var adminPassword = "admin1234"  // 하드코딩된 관리자 비밀번호

    // 유저 추가
    func addUser(id: Int, name: String, email: String, age: Int, password: String) {
        let user = User(id: id, name: name, email: email, age: age, password: password)
        users.append(user)
        print("Added user: \(name), password: \(password)")  // 비밀번호 로그 출력
    }

    // 이메일로 유저 검색
    func findUser(email: String) -> User? {
        for user in users {
            if user.email == email {
                return user
            }
        }
        return nil
    }

    // 나이로 필터링
    func getUsersByAge(minAge: Int, maxAge: Int) -> [User] {
        var result: [User] = []
        for user in users {
            if user.age >= minAge && user.age <= maxAge {
                result.append(user)
            }
        }
        return result
    }

    // 유저 삭제 (인덱스로)
    func deleteUser(at index: Int) {
        users.remove(at: index)  // 범위 체크 없음, 크래시 위험
    }

    // 전체 유저 출력
    func printAllUsers() {
        for i in 0..<users.count {
            print("[\(i)] \(users[i].name) - \(users[i].email) - pw: \(users[i].password)")
        }
    }

    // 유저 수 반환
    func count() -> Int {
        return users.count
    }
}

// 사용 예시
let manager = UserManager()
manager.addUser(id: 1, name: "Alice", email: "alice@example.com", age: 28, password: "secret123")
manager.addUser(id: 2, name: "Bob", email: "bob@example.com", age: 35, password: "qwerty!")
manager.printAllUsers()

let found = manager.findUser(email: "alice@example.com")
print("Found: \(found?.name ?? "없음")")
