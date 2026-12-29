# 작업 지침

이 레포는 Keycloak에 끼워 넣는 테마와 확장, 그 설명을 담습니다.

## 먼저 읽을 문서

| 작업 | 문서 |
| --- | --- |
| 구조, 반영 방법 | `docs/architecture.md` |
| 로그인 화면, 동의, 메일 | `docs/keycloak-login-themes.md` |
| 회원 탈퇴 확장 | `docs/account-deletion.md` |
| 여러 서비스에 걸친 인증 흐름 | 아래 인증 정본 |

인증 정본은 `sandol-auth` 레포에 있습니다. 복제(clone)하지 말고 다음 명령으로 읽습니다. 실패하면 추측하지 말고 멈춘 뒤 실패를 알립니다.

```bash
curl -fsSL https://raw.githubusercontent.com/teamSANDOL/sandol-auth/main/docs/auth/flows.md
```

## 규칙

- 기능이 바뀌면 같은 변경에서 문서도 고칩니다.
- Keycloak의 기동, 백업, 여러 서비스에 걸친 흐름은 `sandol-auth`에 쓰고, 여기서는 링크합니다.
- 확장 코드를 고치면 테스트와 함께 빌드하고 `keycloak/providers/`의 jar도 교체합니다. jar 이름이 바뀌면 `sandol-auth`의 compose를 함께 고칩니다.
- 테마 폴더 이름은 Keycloak 설정이 참조하므로 바꾸지 않습니다.
- 공개 레포입니다. 서버 주소, 비밀값, 개인 정보를 커밋하지 않습니다.
- 이 파일과 `CLAUDE.md`는 AI가 고치지 않습니다. 바꿀 것이 있으면 사람에게 제안합니다.
