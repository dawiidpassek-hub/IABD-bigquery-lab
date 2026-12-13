{{ config(materialized='table') }}

select
    p.pracownik_id,
    p.imie,
    p.nazwisko,
    p.miasto,
    p.stanowisko,
    t.projekt,
    t.waluta,
    count(t.transakcja_id) as liczba_transakcji,
    sum(t.godziny) as suma_godzin,
    sum(t.kwota) as suma_kwot

from {{ ref('trf_pracownicy') }} as p

inner join {{ ref('trf_transakcje') }} as t
    on p.pracownik_id = t.pracownik_id

group by
    p.pracownik_id,
    p.imie,
    p.nazwisko,
    p.miasto,
    p.stanowisko,
    t.projekt,
    t.waluta