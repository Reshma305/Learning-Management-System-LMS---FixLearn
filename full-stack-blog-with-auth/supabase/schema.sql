-- Run this script in Supabase Dashboard > SQL Editor.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text, avatar_url text, created_at timestamptz not null default now()
);
create table if not exists public.posts (
 id uuid primary key default gen_random_uuid(),
 author_id uuid not null references public.profiles(id) on delete cascade,
 title text not null, slug text not null unique, excerpt text, content text not null,
 cover_url text, published boolean not null default false,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index if not exists posts_published_created_idx on public.posts(published,created_at desc);
create index if not exists posts_author_idx on public.posts(author_id);
alter table public.profiles enable row level security;
alter table public.posts enable row level security;
create policy "Profiles are publicly readable" on public.profiles for select using (true);
create policy "Users can create their profile" on public.profiles for insert with check (auth.uid()=id);
create policy "Users can update their profile" on public.profiles for update using (auth.uid()=id) with check (auth.uid()=id);
create policy "Published posts are publicly readable" on public.posts for select using (published=true or auth.uid()=author_id);
create policy "Authors can create posts" on public.posts for insert with check (auth.uid()=author_id);
create policy "Authors can update own posts" on public.posts for update using (auth.uid()=author_id) with check (auth.uid()=author_id);
create policy "Authors can delete own posts" on public.posts for delete using (auth.uid()=author_id);
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path='' as $$
begin insert into public.profiles(id,full_name) values(new.id,new.raw_user_meta_data->>'full_name'); return new; end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();
create or replace function public.set_updated_at() returns trigger language plpgsql as $$
begin new.updated_at=now(); return new; end; $$;
drop trigger if exists posts_updated_at on public.posts;
create trigger posts_updated_at before update on public.posts for each row execute procedure public.set_updated_at();
