fn main() {
    let reference_to_something = no_dangle();
    println!("{}", reference_to_something);
}

fn no_dangle() -> String {
    let s = String::from("hello");

    s
}
