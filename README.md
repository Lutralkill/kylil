# kylil

## Open the website

The site needs no dependencies or build step. The [Pages workflow](./.github/workflows/pages.yml) deploys automatically whenever changes are pushed to `main`; GitHub Pages is configured to use that workflow. The default Pages address is [`https://lutralkill.github.io/kylil/`](https://lutralkill.github.io/kylil/). [`CNAME`](./CNAME) names `kings.com`; for the custom domain to work, configure its DNS to point to GitHub Pages and add `kings.com` in the repository's **Settings → Pages**. After deployment, the site stays online without keeping a computer or terminal running. To preview locally, run `python3 -m http.server` and open `http://localhost:8000/`. The separate [`community-wiki/`](./community-wiki/) page works immediately in read-only guest preview mode, with no account or backend setup.

The community wiki shows sample pages until a public Supabase URL and anon/publishable key are set in [`community-wiki/config.js`](./community-wiki/config.js). The project must expose a readable `public.wiki_pages` table and the comments table below. Visitors can read and post page-specific comments without signing in. Never put a `service_role` key in browser code.
## Shared wiki comments

Run this once in the Supabase SQL editor for the same project configured in `community-wiki/config.js`. Comments are public and anonymous; the database enforces name and content length limits, but there is no account-based moderation or spam prevention.

```sql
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

do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'wiki_comments'
  ) then
    alter publication supabase_realtime add table public.wiki_comments;
  end if;
end;
$$;
```

Realtime updates are delivered through Supabase Realtime; if the table is not already in the `supabase_realtime` publication, the SQL above adds it. Keep the anon key public and rely on row-level security; never expose a `service_role` key.

The daily poll alternates between favorite games and favorite characters, changing at midnight UTC. Once a public Supabase source is configured, vote counts are shared by all visitors.

Community theories are also shared publicly and appear as live cards on the home page. Wiki pages and comments update through Supabase Realtime, so open pages do not need to be refreshed when shared content changes.

## Public poll setup

Set the public Supabase URL and anon/publishable key in [`community-wiki/config.js`](./community-wiki/config.js). In the Supabase SQL editor, create the public tables and RPC:

```sql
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

create policy "Public poll counts are readable"
on public.daily_poll_counts for select to anon using (true);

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
  end;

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

grant select on public.daily_poll_counts to anon;
grant execute on function public.submit_daily_poll_vote(text, date, text, uuid) to anon;
```

The Supabase project should expose the public tables to guest users but never include a `service_role` key in browser configuration.
