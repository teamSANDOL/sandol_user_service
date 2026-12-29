# Keycloak과 이 레포의 구조

## Keycloak이 하는 일

Keycloak은 계정과 비밀번호를 관리하고, 로그인한 사용자에게 토큰을 발급하는 오픈소스 인증 서버입니다. 산돌이 서비스는 로그인을 직접 만들지 않고 Keycloak에 맡깁니다.

| 말 | 뜻 | 산돌이에서는 |
| --- | --- | --- |
| realm | 사용자와 설정을 묶는 단위 | 운영은 `Handol` |
| client | 로그인을 맡기는 앱 | 모바일 앱 `handol-app`, 챗봇 `sandol-kakao-bot` |
| identity provider (IdP) | 로그인을 대신 확인해 주는 외부 서비스 | 카카오, Apple 등 |
| flow | 로그인이나 첫 가입 때 거치는 단계의 순서 | 카카오가 아닌 IdP의 첫 가입에는 동의 화면이 들어간 flow를 지정 |
| 테마 | 화면과 메일의 모양 | 이 레포의 `web/keycloak-theme/` |
| 확장(provider) | 기본 기능에 더하는 Java 프로그램(jar) | 이 레포의 `keycloak/providers/` |

realm, client, IdP, flow의 실제 설정은 코드가 아니라 **Keycloak DB**에 있고 관리자 콘솔에서 바꿉니다. 이 레포를 고쳐도 바뀌지 않습니다. 자세한 개념은 [Keycloak 공식 문서](https://www.keycloak.org/docs/latest/server_admin/)를 봅니다.

## 끼워지는 구조

```mermaid
flowchart LR
    subgraph REPO[sandol_user_service]
        T[web/keycloak-theme]
        A[Apple 로그인 확장 jar]
        D[회원 탈퇴 확장 jar]
    end
    subgraph KC[Keycloak 컨테이너]
        KT["/opt/keycloak/themes"]
        KP["/opt/keycloak/providers"]
    end
    T --> KT
    A --> KP
    D --> KP
    KC --> DB[(Keycloak DB)]
    KC -->|탈퇴 정보| R[auth-relay]
```

`sandol-auth`의 `docker-compose.yml`이 테마는 폴더째, 확장은 jar 파일 하나씩 읽기 전용으로 연결합니다. **jar 파일 이름이 바뀌면 그 compose도 함께 고쳐야 합니다.**

| 위치 | 내용 |
| --- | --- |
| `web/keycloak-theme/handol-app/` | 앱 로그인 화면. `handol`을 물려받아 바뀐 화면만 둡니다 |
| `web/keycloak-theme/handol/` | 한돌이 로그인 화면과 메일 |
| `web/keycloak-theme/sandori/` | 챗봇 로그인 화면과 메일 |
| `keycloak/providers/` | Keycloak이 읽는 jar. 빌드 결과를 커밋합니다 |
| `keycloak/extensions/user-deletion/` | 회원 탈퇴 확장의 소스와 테스트 |
| `base_data/` | realm 설정 예시 |

새 코드를 둘 곳과 코드 규칙은 [conventions.md](conventions.md)에 있습니다.

Apple 로그인 확장의 소스는 이 레포에 없습니다. 공개 프로젝트를 고쳐 만든 [apple-identity-provider-keycloak](https://github.com/teamSANDOL/apple-identity-provider-keycloak)에서 빌드합니다.

## 동작하는 때

| 때 | 동작하는 것 |
| --- | --- |
| 로그인·가입 화면을 그릴 때 | client에 지정한 테마. 지정하지 않으면 realm의 기본 테마 |
| 메일을 보낼 때 | realm에 지정한 메일 테마 하나. client별로 나뉘지 않습니다 |
| Apple로 로그인할 때 | Apple 로그인 확장. 앱이 Apple에서 받은 토큰을 Keycloak 토큰으로 바꿀 때도 씁니다 |
| 계정이 삭제되기 직전 | 회원 탈퇴 확장. auth-relay가 접수해야 계정이 삭제됩니다 |

로그인과 탈퇴의 전체 순서는 [sandol-auth의 인증 흐름](https://github.com/teamSANDOL/sandol-auth/blob/main/docs/auth/flows.md)에 있습니다.

## 고친 뒤 반영

운영에서는 이 레포의 변경을 병합하고 `sandol-auth`의 서브모듈을 갱신한 다음, `sandol-auth` 폴더에서 실행합니다. Keycloak이 다시 뜨는 동안 로그인할 수 없습니다.

| 고친 것 | 반영 |
| --- | --- |
| 테마 | 캐시를 지우고 재시작합니다. [명령](keycloak-login-themes.md#운영-적용-절차) |
| 회원 탈퇴 확장 | [다시 빌드해 jar를 교체](account-deletion.md#빌드와-반영)하고 `docker compose up -d --force-recreate keycloak` |
| realm, client, IdP, flow | 관리자 콘솔에서 바꿉니다. 이 레포로는 반영되지 않습니다 |

Keycloak 버전을 올릴 때는 두 확장이 새 버전에서 동작하는지 확인하고, 테마를 새 버전의 기본 화면과 다시 대조합니다.
