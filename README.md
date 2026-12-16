# 빅슐랭.log (Bigchelin.log)

빅데이터 랩 전용 참여형 **점메추 · 저메추(연구실밥) · 회식장소 · 카페** 지도입니다.
개인 위치 기록이나 동선 데이터는 일절 포함하지 않습니다.

## 주요 기능
- **연구실 입장 비밀번호**: 첫 화면에서 비밀번호(`3230`) 입력 후 입장 (한 번 입력하면 브라우저에 기억)
- **상황별 메뉴 추천**: 점메추(맛집·평범+가볼곳), 저메추(연구실밥), 회식장소, 카페, 연구실 반경 필터
- **카테고리별 독립 랭킹**: 추천수(👍)와 거리 기반 1·2·3위 순위
- **연구실 참여**: 지도 클릭으로 `+ 식당 추가`, 👍 좋아요, 💬 한줄평 댓글

## 1. 개인용 WayLog에서 식당 목록 옮기기
1. 개인용 WayLog의 **`맛집 · 점메추`** 탭 하단에서 **`🌐 빅슐랭 공개용 places.json 내보내기`** 클릭
   *(집, 이동 궤적, 방문 날짜, 카카오 API 키는 자동으로 모두 제외됩니다)*
2. 다운받은 `places.json`을 이 폴더의 `data/places.json`에 덮어쓰기

## 2. GitHub Pages로 무료 공개하기
1. 이 `bigchelin-log` 폴더를 새 GitHub 저장소(Public)로 푸시
2. 저장소 **Settings → Pages → Source: Deploy from a branch (`main` / `root`)** 선택
3. 생성된 `https://<아이디>.github.io/bigchelin-log/` 링크를 연구실 단톡방에 공유

## 3. 실시간 참여 모드 켜기 (Supabase 무료 플랜, 약 3분)
`config.js`를 비워두면 `data/places.json` 기반 로컬 모드로 동작하며, 아래 3단계만 하면 **연구실 전원 실시간 공유(식당 추가·좋아요·댓글)**가 켜집니다.

1. [Supabase](https://supabase.com)에서 무료 프로젝트 생성
2. **SQL Editor**에서 `supabase_schema.sql` 내용 붙여넣고 실행
3. **Project Settings → API**에서 `Project URL`과 `anon public` 키를 복사해 `config.js`에 입력 후 푸시
