-- Tabel transaksi emas Kantong Emas Bank Jago untuk Web Pensiun.
-- Jalankan sekali di Supabase Dashboard, menu SQL Editor, proyek Web Pensiun.

create table if not exists public.transactions_gold (
    id bigint generated always as identity primary key,
    date text not null,
    merchant text,
    order_id text,
    price_per_gram numeric not null default 0,
    idr bigint not null default 0,
    fee bigint not null default 0,
    gram numeric not null default 0,
    created_at timestamptz not null default now()
);

alter table public.transactions_gold enable row level security;

drop policy if exists "transactions_gold publik baca" on public.transactions_gold;
create policy "transactions_gold publik baca"
    on public.transactions_gold
    for select
    using (true);

drop policy if exists "transactions_gold login kelola" on public.transactions_gold;
create policy "transactions_gold login kelola"
    on public.transactions_gold
    for all
    to authenticated
    using (true)
    with check (true);

-- Transaksi pertama Kantong Emas Bank Jago, 16 Desember 2026.
-- Nomor invoice sengaja tidak ditulis di file ini, bisa diedit dari dashboard sesudah login.
insert into public.transactions_gold (date, merchant, order_id, price_per_gram, idr, fee, gram)
select '2026-12-16 23:09', 'Kantong Utama', 'JAGO-20261216-2309', 2166788, 222510, 0, 0.102691
where not exists (
    select 1 from public.transactions_gold where order_id = 'JAGO-20261216-2309'
);
