# sandol_user_service

산돌이의 인증 서버인 Keycloak에 끼워 넣는 화면(테마)과 추가 기능(확장)을 담은 레포입니다. 혼자 실행되는 서버가 아닙니다. `sandol-auth`가 이 레포를 서브모듈로 받아 Keycloak 컨테이너에 연결합니다.

## 역할

- 로그인·가입·탈퇴 화면과 메일의 모양
- Apple 로그인 확장
- 회원 탈퇴 확장: 계정이 삭제되기 전에 연동 정보를 auth-relay로 보냅니다

다음은 이 레포의 책임이 아닙니다.

- Keycloak의 기동, 백업, 복원: [sandol-auth](https://github.com/teamSANDOL/sandol-auth/blob/main/docs/operations/deploy.md)
- 탈퇴 뒤 Apple 토큰 폐기와 카카오 연결 해제: [auth-relay](https://github.com/teamSANDOL/sandol-auth-relay)

담당자: 미정

## 실행

이 레포에는 실행하는 명령이 없습니다. 화면과 확장을 확인하려면 [sandol-auth의 배포 문서](https://github.com/teamSANDOL/sandol-auth/blob/main/docs/operations/deploy.md)대로 Keycloak을 띄웁니다. 고친 것을 반영하는 방법은 [반영](docs/architecture.md#고친-뒤-반영)에 있습니다.

## 문서

| 문서 | 내용 |
| --- | --- |
| [docs/architecture.md](docs/architecture.md) | **처음 볼 문서.** Keycloak이 하는 일, 이 레포가 끼워지는 구조, 동작하는 때, 반영 방법 |
| [docs/keycloak-login-themes.md](docs/keycloak-login-themes.md) | client별 테마, 나이 확인과 동의, 운영 설정 |
| [docs/account-deletion.md](docs/account-deletion.md) | 회원 탈퇴 확장의 설정, 화면, 빌드, 오류 로그 |
| [docs/conventions.md](docs/conventions.md) | 새 코드를 둘 곳, 코드 규칙, 따라 할 수 있는 예시 |
| [sandol-auth: 처음 온 사람을 위한 안내](https://github.com/teamSANDOL/sandol-auth/blob/main/docs/onboarding.md) | 전체 그림, 읽는 순서, 첫 작업 |
| [sandol-auth: 인증 흐름](https://github.com/teamSANDOL/sandol-auth/blob/main/docs/auth/flows.md) | 여러 서비스에 걸친 로그인과 탈퇴 흐름 |

`base_data/`에는 realm 설정의 예시가 있습니다. 운영 설정은 Keycloak DB에 있으며, 이 파일과 다를 수 있습니다.
