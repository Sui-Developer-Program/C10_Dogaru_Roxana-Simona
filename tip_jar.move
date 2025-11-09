// nume_pachet:: nume modul
module tip_jar::tip_jar;

use sui::coin::Coin;
use sui::sui::SUI;

// obiectul poate fi creat, modificat, distrus
// obiectul este creat intr-o functie, si ii apartine functiei
// dar obiectul trebuie sa faca/ sa i se faca ceva actiuni, pentru asta trebuie sa il scoti din funcite,
// pentru a fi scos din functie are nevoie de un key
public struct TipJar has key {
    id: UID,
    no_of_tips: u64,
    total_amount: u64,
    owner: address,
}

fun init(ctx: &mut TxContext) {
    let tip_jar = TipJar {
        id: object::new(ctx),
        no_of_tips: 0,
        total_amount: 0,
        owner: ctx.sender(),
    };
    //il face share pentru ca oricine sa poata folosi obiectul tip_jar
    sui::transfer::share_object(tip_jar);
}

public fun tip(tip_jar: &mut TipJar, payment: Coin<SUI>) {
    tip_jar.no_of_tips = tip_jar.no_of_tips + 1;
    tip_jar.total_amount = tip_jar.total_amount + payment.balance().value();
    sui::transfer::public_transfer(payment, tip_jar.owner);
}
// https://faucet.sui.io/
//pune addresa de wallet.  -- de facut acasa pe acea adresa de IP, addresa pe care am pus-o in formular
