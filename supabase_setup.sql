-- 오르보 · 보보 타운 친구 서버 (Supabase 무료 플랜)
-- Supabase > SQL Editor 에 통째로 붙여 넣고 Run 하면 끝나요. 여러 번 실행해도 괜찮아요.
-- 혈당 숫자는 이 표에 절대 저장하지 않아요. 프로필(별명·색·레벨·친구 코드)과 응원 카드·방명록·함께 목표만 들어가요.

create table if not exists public.docs (
  path  text primary key,                 -- 예: profiles/<uid>, mail/<id>, guest/<uid>/notes/<id>
  col   text not null,                    -- 예: profiles, mail, guest/<uid>/notes
  id    text not null,
  data  jsonb not null default '{}'::jsonb,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  at    timestamptz not null default now()
);
create index if not exists docs_col_idx on public.docs (col);
alter table public.docs replica identity full;
alter table public.docs enable row level security;

-- 읽기: 로그인(익명 포함)한 친구만. 신고(reports)는 쓴 사람만 볼 수 있어요.
drop policy if exists docs_read on public.docs;
create policy docs_read on public.docs for select to authenticated
  using (col <> 'reports' or owner = auth.uid());

-- 쓰기: 내 것만. 프로필·기여 문서는 내 아이디로만, 크기는 8KB까지.
drop policy if exists docs_insert on public.docs;
create policy docs_insert on public.docs for insert to authenticated
  with check (
    owner = auth.uid()
    and col ~ '^(profiles|contrib|mail|posts|reports|guest/[^/]+/notes)$'
    and (col not in ('profiles', 'contrib') or id = auth.uid()::text)
    and octet_length(data::text) < 8192
  );
drop policy if exists docs_update on public.docs;
create policy docs_update on public.docs for update to authenticated
  using (owner = auth.uid())
  with check (owner = auth.uid() and octet_length(data::text) < 8192);
drop policy if exists docs_delete on public.docs;
create policy docs_delete on public.docs for delete to authenticated
  using (owner = auth.uid());

-- 실시간(친구가 응원 카드를 보내면 바로 보이게)
do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null; end $$;
