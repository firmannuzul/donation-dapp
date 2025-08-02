module donation_dapp::donation {
    use sui::tx_context::{Self, TxContext};
    use sui::object::{Self, UID};
    use sui::transfer;
    use std::vector;

    /// Struct Donation yang bisa disimpan dan diakses, tapi TIDAK pakai ability drop
    public struct Donation has key, store {
        id: UID,
        total: u64,
        donors: vector<address>,
        owner: address,
    }

    /// Entry function untuk membuat objek Donation baru
    public entry fun create_donation(ctx: &mut TxContext) {
        let donation = Donation {
            id: object::new(ctx),
            total: 0,
            donors: vector::empty(),
            owner: tx_context::sender(ctx),
        };
        transfer::share_object(donation);
    }

    /// Fungsi untuk menyumbang (tidak pakai amount dari ctx, hanya simpan donor & hitung total donasi)
    public entry fun donate(d: &mut Donation, ctx: &mut TxContext) {
        let sender = tx_context::sender(ctx);
        d.total = d.total + 1; // Dummy count, bisa lo ubah nanti jadi coin transfer
        vector::push_back(&mut d.donors, sender);
    }

    /// Cek total donasi
    public fun get_total(d: &Donation): u64 {
        d.total
    }

    /// Cek semua donor
    public fun get_donors(d: &Donation): vector<address> {
        d.donors
    }

    /// Fungsi hanya owner bisa menarik donasi (nanti bisa lo tambahkan logic transfer Coin<SUI>)
    public entry fun withdraw(d: &mut Donation, ctx: &mut TxContext) {
        let sender = tx_context::sender(ctx);
        assert!(sender == d.owner, 0);
        // Placeholder logic - belum ada Coin<SUI> transfer
    }
}
