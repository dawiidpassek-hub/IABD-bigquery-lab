select
    p.`_id` as pracownik_id,
    s.umiejetnosc,
    s.lata_doswiadczenia
from {{ source('raw_mongo', 'raw_pracownicy') }} as p,
unnest([
    struct('Java' as umiejetnosc,
        p.Doswiadczenie.Java as lata_doswiadczenia),
    struct('C++', p.Doswiadczenie.`C++`),
    struct('MongoDB', p.Doswiadczenie.MongoDB),
    struct('C#', p.Doswiadczenie.`C#`),
    struct('Python', p.Doswiadczenie.Python),
    struct('Angular', p.Doswiadczenie.Angular),
    struct('Elixir', p.Doswiadczenie.Elixir),
    struct('Robot', p.Doswiadczenie.Robot),
    struct('Selenium', p.Doswiadczenie.Selenium),
    struct('SapERP', p.Doswiadczenie.SapERP)
]) as s
where s.lata_doswiadczenia is not null