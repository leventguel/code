fn main() {
    let user1 = build_user("anotheremail@example.com".to_string(), "user1".to_string());
    println!("{}", user1.email);
}

struct User {
    active: bool,
    username: String,
    email: String,
    sign_in_count: u64,
}

fn build_user(email: String, username: String) -> User {
    User {
        active: true,
        username: username,
        email: email,
        sign_in_count: 1,
    }
}
