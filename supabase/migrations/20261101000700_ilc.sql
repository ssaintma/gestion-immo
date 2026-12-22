-- Indice des loyers commerciaux (ILC) du 3e trimestre de chaque année, publié par l'INSEE.
-- Sert à calculer le loyer révisé à chaque anniversaire du bail ; l'indice de référence du bail reste dans les hypothèses.
create table public.ilc (
  annee  int primary key,
  indice numeric not null check (indice > 0)
);

alter table public.ilc enable row level security;
create policy "lecture membres" on public.ilc for select to authenticated using (public.mon_role() is not null);
create policy "ecriture editeurs" on public.ilc for all to authenticated
  using (public.mon_role() = 'editeur') with check (public.mon_role() = 'editeur');

alter publication supabase_realtime add table public.ilc;

insert into public.ilc (annee, indice) values (2025, 137.09), (2026, 138.50);
