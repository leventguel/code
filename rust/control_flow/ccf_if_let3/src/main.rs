#[derive(Debug)] // so we can inspect the state in a minute
enum UsState {
    Alabama,
    Alaska,
    // --snip--
}

#[derive(Debug)] // so we can inspect the state in a minute
enum Coin {
    Penny,
    Nickel,
    Dime,
    Quarter(UsState),
}

fn value_in_cents(coin: Coin) -> u8 {
    let mut count = 0;
    match coin {
        Coin::Penny => 1,
        Coin::Nickel => 5,
        Coin::Dime => 10,
        Coin::Quarter(state) => println!("State quarter from {:?}!", state),
        _ => count += 1,
    };
    
}

fn main()
{
    let state = UsState::Alabama;
    let coin = Coin::Quarter(state);
    println!("{}", value_in_cents(coin));
}
