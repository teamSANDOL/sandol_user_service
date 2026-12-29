# 코드 규칙

지금 코드와 설정에서 확인되는 규칙만 적습니다. 새로 정한 규칙이 아닙니다. 팀이 정하지 않은 것은 [정해지지 않음](#정해지지-않음)에 있습니다. 폴더의 책임은 [구조 문서](architecture.md#끼워지는-구조)에 있습니다.

## 새 코드를 둘 곳

| 추가하는 것 | 둘 곳 |
| --- | --- |
| 앱에서만 다르게 보일 화면 | `web/keycloak-theme/handol-app/login/`. 바뀐 파일만 두고 나머지는 `handol`을 물려받습니다 |
| 한돌이 공통 화면 | `web/keycloak-theme/handol/login/` |
| 챗봇 로그인 화면 | `web/keycloak-theme/sandori/login/` |
| 화면 문구 | 각 테마의 `messages/messages_ko.properties`와 `messages_en.properties`를 함께 고칩니다 |
| CSS, JS, 그림 | 각 테마의 `login/resources/` |
| 탈퇴 확장의 코드 | `keycloak/extensions/user-deletion/src/main/java/kr/sandori/keycloak/deletion/` |
| 탈퇴 확장의 테스트 | `src/test/java/`의 같은 패키지에 `<클래스>Test.java` |

## 테마

- 화면 파일의 이름은 Keycloak 기본 테마와 같아야 합니다. 이름이 다르면 덮어쓰지 못합니다.
- 기본 화면에 있는 form의 주소, 입력칸 이름, 숨은 값, 스크립트는 그대로 둡니다. 바꾸면 로그인이 동작하지 않을 수 있습니다.
- 약관과 처리방침 주소는 화면에 직접 쓰지 않고 `theme.properties`에 둡니다.
- 여러 테마에 같은 내용이 복사된 파일이 있습니다. 함께 고칠 파일은 [테마 문서](keycloak-login-themes.md)를 봅니다.

## 회원 탈퇴 확장

- Java 21, 대상 Keycloak 버전은 `build.gradle`의 `keycloakVersion`입니다.
- 테스트는 JUnit 5를 쓰고 `./gradlew build`에서 함께 돌립니다.
- 로그는 `[sandol-user-deletion]`으로 시작합니다. 토큰, 이메일, 키는 남기지 않습니다.
- 빌드한 jar를 `keycloak/providers/`에 함께 커밋합니다.

## 정해지지 않음

- FTL, CSS, JS, Java의 포맷과 린트 도구
- 테마를 바꿨을 때 확인할 화면의 범위와 방법
- 여러 레포가 함께 쓸 공통 규칙과 그 문서의 위치
