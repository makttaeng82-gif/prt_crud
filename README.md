# CRUD 연습 프로젝트

## 스택

- Backend: Spring Boot 3.5.14, Java 25, Gradle Wrapper
- Frontend: Vite, React, TypeScript
- DB: PostgreSQL 16
- Migration: Flyway

## 로컬 실행

```powershell
docker compose up -d
```

```powershell
cd backend
.\gradlew.bat bootRun
```

```powershell
cd frontend
npm.cmd install
npm.cmd run dev
```

- Backend: http://localhost:8080
- Frontend: http://localhost:5173
- Health check: http://localhost:8080/api/health

## DB 계정

- database: `root`
- username: `root`
- password: `root`

## IntelliJ 설정

1. `C:\Users\maktt\Documents\crud` 폴더를 연다.
2. Gradle 프로젝트는 `backend`의 `build.gradle`을 인식시킨다.
3. JDK는 현재 PC에 설치된 Java 25를 선택한다.
4. 프론트는 IntelliJ Terminal에서 `frontend`로 이동해 `npm.cmd install`, `npm.cmd run dev`를 실행한다.

## 기능 설계 메모

- 회원/관리자: `users.role`로 `USER`, `ADMIN` 분리.
- CRUD 게시글: `posts`.
- 댓글/대댓글: `comments.parent_id`.
- 알림: `notifications`.
- 쪽지: `messages`.
- 파일/이미지: `attachments`. 실제 파일은 로컬 디스크 또는 S3 같은 객체 스토리지에 저장하고 DB에는 메타데이터만 저장.
- 추천/비추천: `post_reactions`, 사용자당 게시글 1회 제한.
- 조회수: `posts.view_count`. 중복 조회 방지는 Redis 도입 전에는 세션/IP 기준으로 단순 처리 가능.
- 인기글: `like_count`, `view_count`, `created_at` 조합으로 산정.
- 링크 공유: 프론트 라우팅 URL 복사 기능으로 시작.

## 보완할 점

- 인증은 세션 방식 또는 JWT 방식 중 하나를 먼저 정해야 한다.
- 파일 업로드는 확장자, MIME 타입, 크기 제한, 저장 경로 접근 차단이 필요하다.
- 알림 실시간화가 필요하면 SSE부터 권장한다. WebSocket은 채팅 수준 상호작용이 필요할 때 도입한다.
- 조회수/인기글 정확도가 중요하면 Redis를 추가한다.
- 운영 배포까지 생각하면 파일 저장소는 로컬 디스크보다 S3 호환 스토리지가 낫다.
