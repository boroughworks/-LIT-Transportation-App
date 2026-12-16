-- LIT initial Supabase schema (PostgreSQL)
create extension if not exists pgcrypto;

create type public.project_status as enum ('submitted','in_review','active','concept','community_review','completed');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'LIT Member',
  organization text,
  bio text,
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.projects (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid references public.profiles(id) on delete set null,
  title text not null check (char_length(title) between 3 and 140),
  category text not null check (category in ('School Buses','Automobiles','Micromobility','Infrastructure','Safety')),
  location text,
  description text not null check (char_length(description) between 10 and 5000),
  status public.project_status not null default 'submitted',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.project_votes (
  project_id uuid not null references public.projects(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (project_id,user_id)
);

create table public.comments (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  author_id uuid not null references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 3000),
  created_at timestamptz not null default now()
);

create table public.partnerships (
  id uuid primary key default gen_random_uuid(),
  organization_name text not null,
  contact_user_id uuid references public.profiles(id) on delete set null,
  focus_area text,
  description text,
  status text not null default 'pending',
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.projects enable row level security;
alter table public.project_votes enable row level security;
alter table public.comments enable row level security;
alter table public.partnerships enable row level security;

create policy "Profiles are viewable by everyone" on public.profiles for select using (true);
create policy "Users update own profile" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
create policy "Users insert own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "Projects are viewable by everyone" on public.projects for select using (true);
create policy "Authenticated users submit projects" on public.projects for insert to authenticated with check (auth.uid() = owner_id);
create policy "Owners update own projects" on public.projects for update to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create policy "Votes are viewable by everyone" on public.project_votes for select using (true);
create policy "Users vote as themselves" on public.project_votes for insert to authenticated with check (auth.uid() = user_id);
create policy "Users remove own votes" on public.project_votes for delete to authenticated using (auth.uid() = user_id);
create policy "Comments are viewable by everyone" on public.comments for select using (true);
create policy "Authenticated users comment as themselves" on public.comments for insert to authenticated with check (auth.uid() = author_id);
create policy "Partnerships visible to authenticated users" on public.partnerships for select to authenticated using (true);
create policy "Authenticated users request partnerships" on public.partnerships for insert to authenticated with check (auth.uid() = contact_user_id);
