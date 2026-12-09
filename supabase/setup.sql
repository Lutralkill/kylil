create table if not exists public.wiki_pages (
  id text primary key,
  title text not null,
  content text not null,
  category text not null default 'Lore',
  updated_at timestamptz not null default now()
);

alter table public.wiki_pages
add column if not exists category text not null default 'Lore';

alter table public.wiki_pages enable row level security;

drop policy if exists "Public wiki pages are readable" on public.wiki_pages;
create policy "Public wiki pages are readable"
on public.wiki_pages for select to anon using (true);

grant select on public.wiki_pages to anon;

insert into public.wiki_pages (id, title, content, category)
values
  ('worlds-hearts', 'Worlds and their hearts', 'Each world has its own story, but the people who travel between them carry their friendships and memories along.', 'Worlds'),
  ('wayfinder-trio', 'The Wayfinder Trio', 'Terra, Aqua, and Ventus train together and promise to stay connected. Their separate journeys become one of the stories that shapes the wider archive.', 'Characters'),
  ('sora', 'Sora', 'Sora is the central Keyblade wielder of the series, known for his optimism, compassion, and willingness to reach into darkness to bring friends home.', 'Characters'),
  ('keyblades', 'Keyblades', 'Keyblades are mystical weapons that resemble oversized keys. They can lock or unlock pathways, dispel darkness, and choose wielders through a ceremony or inherited bond.', 'Lore'),
  ('organization-xiii', 'Organization XIII', 'Organization XIII is a group of Nobodies seeking hearts of their own. Its members use specialized powers and pursue Kingdom Hearts through missions across many worlds.', 'Organizations'),
  ('hearts-connections', 'Hearts and connections', 'Hearts link the characters across distance, memory, and form. A heart can be lost or divided, but bonds of friendship repeatedly guide characters toward reunion.', 'Lore'),
  ('destiny-islands', 'Destiny Islands', 'A peaceful island home shaped by Sora, Riku, and Kairi''s childhood dreams. The islands become a recurring symbol of belonging and the path back to one another.', 'Worlds'),
  ('master-xehanort', 'Master Xehanort', 'The principal architect of the Dark Seeker Saga seeks to bring about a Keyblade War and prove the balance of light and darkness by forcing a final conflict.', 'Characters'),
  ('master-of-masters', 'The Master of Masters', 'The founder of the Foreteller era gave five apprentices roles in the coming conflict, passed a secret assignment to Luxu, and disappeared behind a web of prophecies.', 'Characters'),
  ('ephemer', 'Ephemer', 'Ephemer befriends the Player in Union χ and investigates Daybreak Town''s true history. His surviving legacy becomes the foundation of Scala ad Caelum.', 'Characters'),
  ('skuld', 'Skuld', 'Skuld is a Union χ wielder who joins Ephemer and the Player in resisting the foretold disaster. After the Keyblade War, she searches for the scattered Union leaders.', 'Characters'),
  ('foretellers', 'The Five Foretellers', 'Ira, Invi, Aced, Gula, and Ava lead five unions under a Book of Prophecies. Ava protects the Dandelions, while Ira, Aced, Gula, and Invi fall into increasing distrust.', 'Characters'),
  ('dandelions', 'The Dandelions', 'Ava recruits selected Union χ wielders to survive the Keyblade War and preserve the light in a new world. Their scattered leaders later include Skuld, Brain, Ephemer, Lauriam, and Elrena.', 'Organizations'),
  ('xehanort-eraqus', 'Xehanort and Eraqus', 'Dark Road follows Xehanort and Eraqus from Scala ad Caelum as classmates investigating disappearing wielders. Their opposing responses to that darkness and loss shape the next century.', 'Lore'),
  ('scala-ad-caelum', 'Scala ad Caelum', 'The city is the setting of Dark Road and later becomes a major center of Keyblade Masters. Its era, architecture, and records preserve fragments of the Union and First Keyblade War.', 'Worlds')
on conflict (id) do nothing;

create table if not exists public.wiki_comments (
  id uuid primary key default gen_random_uuid(),
  page_id text not null check (char_length(btrim(page_id)) between 1 and 200),
  author text not null check (char_length(btrim(author)) between 1 and 40),
  content text not null check (char_length(btrim(content)) between 1 and 2000),
  created_at timestamptz not null default now()
);

create index if not exists wiki_comments_page_created_idx
on public.wiki_comments (page_id, created_at);

alter table public.wiki_comments enable row level security;

drop policy if exists "Public wiki comments are readable" on public.wiki_comments;
create policy "Public wiki comments are readable"
on public.wiki_comments for select to anon using (true);

drop policy if exists "Visitors can post wiki comments" on public.wiki_comments;
create policy "Visitors can post wiki comments"
on public.wiki_comments for insert to anon
with check (
  char_length(btrim(page_id)) between 1 and 200
  and char_length(btrim(author)) between 1 and 40
  and char_length(btrim(content)) between 1 and 2000
);

grant select, insert on public.wiki_comments to anon;

create table if not exists public.community_theories (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(btrim(title)) between 1 and 100),
  confidence text not null check (confidence in ('Speculative', 'Possible', 'Likely', 'Unconfirmed')),
  evidence text not null check (char_length(btrim(evidence)) between 1 and 600),
  counterpoint text not null check (char_length(btrim(counterpoint)) between 1 and 600),
  created_at timestamptz not null default now()
);

alter table public.community_theories enable row level security;

drop policy if exists "Public community theories are readable" on public.community_theories;
create policy "Public community theories are readable"
on public.community_theories for select to anon using (true);

drop policy if exists "Visitors can share community theories" on public.community_theories;
create policy "Visitors can share community theories"
on public.community_theories for insert to anon
with check (
  char_length(btrim(title)) between 1 and 100
  and confidence in ('Speculative', 'Possible', 'Likely', 'Unconfirmed')
  and char_length(btrim(evidence)) between 1 and 600
  and char_length(btrim(counterpoint)) between 1 and 600
);

grant select, insert on public.community_theories to anon;

create table if not exists public.daily_poll_participants (
  voter_id uuid not null,
  poll_id text not null,
  poll_date date not null,
  option text not null,
  primary key (voter_id, poll_id, poll_date)
);

create table if not exists public.daily_poll_counts (
  poll_id text not null,
  poll_date date not null,
  option text not null,
  vote_count bigint not null default 0,
  primary key (poll_id, poll_date, option)
);

alter table public.daily_poll_participants enable row level security;
alter table public.daily_poll_counts enable row level security;

drop policy if exists "Public poll counts are readable" on public.daily_poll_counts;
create policy "Public poll counts are readable"
on public.daily_poll_counts for select to anon using (true);

grant select on public.daily_poll_counts to anon;

create or replace function public.submit_daily_poll_vote(
  p_poll_id text,
  p_poll_date date,
  p_option text,
  p_voter_id uuid
) returns bigint
language plpgsql
security definer
set search_path = public
as $$
declare
  resulting_count bigint;
begin
  if exists (
    select 1 from public.daily_poll_participants
    where voter_id = p_voter_id
      and poll_id = p_poll_id
      and poll_date = p_poll_date
  ) then
    select vote_count into resulting_count
    from public.daily_poll_counts
    where poll_id = p_poll_id
      and poll_date = p_poll_date
      and option = p_option;
    return coalesce(resulting_count, 0);
  end if;

  insert into public.daily_poll_participants (voter_id, poll_id, poll_date, option)
  values (p_voter_id, p_poll_id, p_poll_date, p_option);

  insert into public.daily_poll_counts (poll_id, poll_date, option, vote_count)
  values (p_poll_id, p_poll_date, p_option, 1)
  on conflict (poll_id, poll_date, option)
  do update set vote_count = public.daily_poll_counts.vote_count + 1
  returning vote_count into resulting_count;

  return resulting_count;
end;
$$;

grant execute on function public.submit_daily_poll_vote(text, date, text, uuid) to anon;

do $$
declare
  table_name text;
begin
  if not exists (select 1 from pg_publication where pubname = 'supabase_realtime') then
    raise exception 'The supabase_realtime publication is required for live updates';
  end if;

  foreach table_name in array array['wiki_pages', 'wiki_comments', 'community_theories', 'daily_poll_counts']
  loop
    if not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime'
        and schemaname = 'public'
        and tablename = table_name
    ) then
      execute format('alter publication supabase_realtime add table public.%I', table_name);
    end if;
  end loop;
end;
$$;
