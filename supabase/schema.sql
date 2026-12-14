create table public.invoices(id uuid primary key default gen_random_uuid(),owner uuid not null references auth.users(id),number text not null,seller text not null,gstin text not null,client text not null,description text not null,amount numeric(12,2) not null check(amount>0),rate numeric not null check(rate in (0,5,12,18,28)),issued date not null,interstate boolean not null,paid boolean not null default false,unique(owner,number));
alter table public.invoices enable row level security;
create policy own_read on public.invoices for select to authenticated using(owner=auth.uid());
create policy own_insert on public.invoices for insert to authenticated with check(owner=auth.uid());
create policy own_update on public.invoices for update to authenticated using(owner=auth.uid()) with check(owner=auth.uid());
revoke all on public.invoices from anon,authenticated;
grant select,insert on public.invoices to authenticated;
grant update(paid) on public.invoices to authenticated;
