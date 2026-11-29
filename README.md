# 보보 타운 (ORBO)

1형 당뇨가 있는 초등학생을 위한 3D 마을 게임 시안입니다. 디지털 스페이스 디자인2 · 팀 혈당스파이크.

- 브랜드: 오르보(ORBO) · 마스코트: 보보
- 웹으로 열기: https://zhiying163-alt.github.io/orbo/
- 서체: 망고보드 별별체(리아모어소프트), 페이퍼로지(OFL)

## 이 웹사이트에서 되는 것

- 친구 추가(친구 코드), 친구 신청, 응원 카드, 방명록, 이번 주 함께 목표, 마을에서 같이 놀기(접속한 친구 보기·빠른 대화·모험 초대)
  → Supabase 무료 프로젝트를 연결하면 진짜로 작동해요. 연결 전에는 예시 친구로 움직여요.
- 보보와 진짜 AI 대화, 목소리 듣기·말하기는 Claude 아티팩트 링크에서만 돼요: https://claude.ai/artifact/WHEuBieaihfoK8VY73r4WK
- 자유 글쓰기 친구 서버(채팅)는 열린 웹에서는 안전을 위해 예시로만 보여요.
- 혈당 숫자는 서버에 올라가지 않고, 친구끼리 공유·비교하지 않아요.

## 친구 서버 연결하기 (Supabase, 무료)

1. https://supabase.com 에서 새 프로젝트 만들기
2. Authentication → Sign In / Providers → **Allow anonymous sign-ins** 켜기
3. SQL Editor에 `supabase_setup.sql` 내용을 붙여 넣고 Run
4. Project Settings → API에서 **Project URL**과 **anon public** 키를 복사해 `orbo-config.js`에 넣기
   (`service_role` 키는 절대 넣지 않기)
