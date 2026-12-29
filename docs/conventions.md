# 코드 규칙

새 코드를 어디에, 어떻게 쓰는지 설명합니다. 처음이라면 [화면 문구를 바꾸는 예](#예시-화면-문구-바꾸기)부터 봅니다. 팀이 아직 정하지 않은 것은 [제안](#제안-예시안)에 따로 적었고, 나머지는 지금 코드와 설정에서 확인되는 규칙입니다. 폴더의 책임은 [구조 문서](architecture.md#끼워지는-구조)에 있습니다.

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

## 예시: 화면 문구 바꾸기

한돌이 회원가입 화면의 제목(`registerTitle`)을 바꾼다고 가정한 예입니다.

**1. 문구가 있는 곳을 모두 찾습니다.** 화면 파일(`.ftl`)에는 문구 대신 키가 적혀 있습니다.

```bash
grep -rn "registerTitle" web/keycloak-theme --include='*.ftl' --include='*.properties'
```

**2. 어느 테마를 고칠지 정합니다.** `handol-app`에 같은 키가 있으면 앱 화면에는 그 값이 나오고, 없으면 `handol`의 값이 나옵니다. `sandori`는 챗봇 화면이라 따로 고칩니다.

**3. 한국어와 영어를 함께 고칩니다.**

```properties
# messages_ko.properties
registerTitle=한돌이 회원가입

# messages_en.properties
registerTitle=Sign up for Handol
```

문구를 화면 파일에 직접 쓰지 않습니다. 직접 쓰면 영어 화면에도 한국어가 나옵니다.

```html
<!-- 나쁨 -->
<h1>한돌이 회원가입</h1>

<!-- 좋음 -->
<h1>${msg("registerTitle")}</h1>
```

**4. 확인하고 PR을 엽니다.** Keycloak에 [반영](architecture.md#고친-뒤-반영)해 한국어와 영어 화면을 봅니다. 볼 수 없었다면 PR에 확인하지 못했다고 적습니다.

동의 문구(`priv*`, `termsText`)는 처리방침과 맞아야 합니다. [점검 항목](keycloak-login-themes.md#수집-항목목적보유-기간을-바꿀-때-점검-항목)을 먼저 봅니다.

## 제안 (예시안)

팀이 정하지 않아 예시로 적었습니다. 정해지면 위로 옮깁니다.

| 정할 것 | 예시안 |
| --- | --- |
| 테마를 바꾼 뒤 확인할 범위 | 바꾼 화면을 휴대폰 너비와 PC 너비에서 한국어와 영어로 봅니다. 로그인이나 가입 화면이면 실제로 한 번 해 봅니다 |
| 화면을 바꾼 PR | 바꾸기 전과 후의 화면 사진을 붙입니다 |
| 확장의 테스트 범위 | 새 기능과 버그 수정에는 테스트를 붙입니다 |
| 포맷과 린트 도구 | 정하기 전까지는 고치는 파일의 들여쓰기와 모양을 따릅니다 |

브랜치, 커밋, PR 규칙은 [sandol-auth의 작업 규칙](https://github.com/teamSANDOL/sandol-auth/blob/main/docs/conventions.md)에 있습니다.
