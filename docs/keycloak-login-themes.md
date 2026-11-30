# Keycloak 로그인 테마 (client별 분리)

Keycloak은 client마다 다른 로그인 테마를 쓸 수 있다. 이 저장소에는 세 테마가 있다.

| 테마 | 경로 | 용도 |
| --- | --- | --- |
| `handol` | `web/keycloak-theme/handol/login/` | 앱 client. Figma 디자인, 서비스명 '한돌이' |
| `handol-app` | `web/keycloak-theme/handol-app/login/` | 앱 client `handol-app` 전용. `handol`을 부모로 두고 로그인·가입·비밀번호 찾기 화면만 앱 디자인(Figma 2:3964·2:4015·2:4057)으로 덮어쓴다 |
| `sandori` | `web/keycloak-theme/sandori/` | 챗봇 client(auth-relay 경유)와 realm 기본값. 기존 디자인, '산돌이' |

- 이메일 테마는 realm 단위라서 client별로 나뉘지 않는다. `handol/email`(한돌이)과 `sandori/email`(산돌이)이 있고, Realm settings → Themes → Email theme 으로 고른다.
- 테마 디렉터리 이름은 realm·client 설정이 참조하므로 바꾸지 않는다.

## client 구분

| 구분 | clientId | 근거 |
| --- | --- | --- |
| 앱 | `handol-app` | 앱 로그인 client |
| 챗봇 | `sandol-kakao-bot` | relay `clients.json`의 client_id, redirect URI가 `/relay/oidc/callback` |


## 만 14세 이상 확인과 필수 동의

| 가입 경로 | 확인하는 곳 |
| --- | --- |
| 아이디/비밀번호 | 가입 폼 `register.ftl`(세 테마) |
| 카카오 | 카카오싱크 간편가입의 필수「만 14세 이상」동의. Keycloak 화면을 추가하지 않는다 |
| Apple 등 나머지 identity provider | 첫 로그인의 Review Profile `idp-review-user-profile.ftl`(세 테마): 만 14세 + 이용약관·개인정보 수집·이용·국외 이전 동의 |

- 메시지 키는 `ageRequired`. 자기신고라서 체크박스에 `name` 이 없고 서버는 검사·기록하지 않는다(브라우저 `required` 만). Review Profile 폼에 `novalidate` 를 넣으면 확인이 무력화된다.
- Review Profile 의 필수 동의 3개도 같은 방식이다(`name` 없음, 서버 기록 없음). 개인정보 수집·이용 안내(항목·목적·보유 기간·거부권)는 handol-app 은 시트, handol·sandori 는 체크박스 아래 글상자에 보인다. 문구 키(`priv*`, `kind*`, `table*`, `*ViewLabel`)는 handol-app·handol·sandori 메시지에 각각 있으므로 바꿀 때 함께 고친다.
- 약관·처리방침·국외 이전 주소는 각 테마 `theme.properties` 의 `termsUrl`·`privacyPolicyUrl`·`overseasTransferUrl`(handol·handol-app 은 handol.app, sandori 는 sandori.kr).
- handol-app 의 동의 마크업은 `consents.ftl` 하나를 가입 폼과 Review Profile 이 같이 쓴다.
- sandori·handol 의 아이디 가입 폼에는 국외 이전 동의 체크가 없다(이번 변경 범위 밖).
- Review Profile 화면 구성: 만 14세·동의 3개 + **값이 비어 있는 필수 항목**. 서버 검증 오류가 있는 항목은 값이 있어도 보인다. 값이 있는 아이디·이메일은 `editAccountFields`(접힘)를 펼쳐 고칠 수 있다. 같은 계정이 있어「정보 다시 확인하기」로 돌아오면 검증 오류 없이 화면이 다시 뜨기 때문이다. 나머지 값은 hidden 으로 그대로 보내고, 비어 있는 선택 항목은 보내지 않는다. 입력칸이 없으면 제목·버튼은 `termsPageTitle`·`termsAcceptButton` 이다. 분류는 `idp-review.ftl`(`handol` 의 것을 `handol-app` 이 상속한다. `sandori` 는 같은 내용의 복사본이라 함께 고친다).
- 필수 작업 `TERMS_AND_CONDITIONS` 는 쓰지 않는다.
- Review Profile 화면은 first broker login 에서만 나온다(프로필 수정·VERIFY_PROFILE 의 `login-update-profile.ftl` 에는 없다). 계정이 만들어지기 전이므로 이탈하면 계정이 남지 않는다. 이미 연결된 계정의 재로그인에는 나오지 않고, 같은 이메일의 기존 계정에 연결하는 첫 로그인에는 나온다.
- **한계**: 카카오 flow 에서도 필수 정보가 빠지면(`missing`) Review Profile 이 뜨고 만 14세·동의 체크박스가 함께 나온다. 템플릿에는 identity provider 정보가 전달되지 않아 구분하지 않는다.
- **한계**: first broker login flow 를 거치지 않는 가입(예: token exchange)에는 화면이 없다.
- 이 화면에서 사용자는 IdP 가 준 아이디·이메일을 고칠 수 있다(user profile 편집 권한을 따른다). 계정 연결은 IdP 사용자 식별자 기준이다. 이메일을 바꾸면 `Trust email` 이 적용되지 않아 미인증 상태가 되고, 아이디나 이메일을 바꾼 경우 기존 계정 연결의 메일 인증 단계는 건너뛰고 다음 인증 방법(기존 계정 로그인)으로 넘어간다.

### flow 나누기

테마를 먼저 배포하고 캐시를 지운 뒤(「운영 적용 절차」3번) 설정한다. 카카오 IdP 와 `first broker login` flow 는 바꾸지 않는다. 복제한 flow 만 Review Profile 을 항상 켜고, 카카오가 아닌 identity provider 에 지정한다. 새 identity provider 를 추가할 때도 지정해야 한다.

Admin Console:

1. Authentication → `first broker login` → Action → Duplicate, 이름 `first broker login consent`
2. 복제한 flow 의 `Review Profile` 톱니 → `Update Profile on First Login` = `On`
3. Identity providers → Apple(그 밖의 비카카오 IdP) → `First login flow override` = `first broker login consent`

kcadm (로그인은 아래「kcadm 예시」의 `config credentials` 와 같다. `<alias>` 는 IdP alias):

```bash
KC=/opt/keycloak/bin/kcadm.sh
R=<realm>
$KC create "authentication/flows/first%20broker%20login/copy" -r $R -s "newName=first broker login consent"
# idp-review-profile 줄의 authenticationConfig 가 설정 id. 원본 flow 와 다른 id 인지 확인한다.
$KC get "authentication/flows/first%20broker%20login%20consent/executions" -r $R
$KC get authentication/config/<config-id> -r $R   # alias 확인
$KC update authentication/config/<config-id> -r $R -b '{"id":"<config-id>","alias":"<alias 그대로>","config":{"update.profile.on.first.login":"on"}}'
$KC update identity-provider/instances/<alias> -r $R -s "firstBrokerLoginFlowAlias=first broker login consent"
```

- 복제는 원본의 현재 실행 구성을 그대로 가져온다. 원본에 설정이 없어 `authenticationConfig` 가 비어 있으면 Admin Console 2번으로 설정한다.
- 원본 flow 를 이후에 고쳐도 복제본에는 반영되지 않는다.

롤백(IdP 를 되돌린 뒤 flow 삭제):

```bash
$KC update identity-provider/instances/<alias> -r $R -s "firstBrokerLoginFlowAlias=first broker login"
$KC get authentication/flows -r $R --fields id,alias
$KC delete authentication/flows/<flow-id> -r $R
```

원래 지정이 `first broker login` 이 아니었다면 그 값으로 되돌린다. 테마까지 되돌리면 체크박스가 사라진다.

## 수집 항목·목적·보유 기간을 바꿀 때 (점검 항목)

처리방침의 수집 항목·목적·보유 기간을 바꾸면 **아래 키와 `termsText` 도 함께 고친다.** 동의 화면의 안내는 테마에 복사된 문구라 정책 페이지를 고쳐도 따라 바뀌지 않는다.

- 키: `privReqItems`, `privReqPurpose`, `privOptItems`, `privOptPurpose`, `privPeriod`, `privNote`, `termsText`

| 파일 (`web/keycloak-theme/` 기준, `ko`·`en` 모두) | 고칠 키 |
| --- | --- |
| `handol-app/login/messages/messages_{ko,en}.properties` | `priv*` (`termsText` 는 `handol` 상속) |
| `handol/login/messages/messages_{ko,en}.properties` | `priv*`, `termsText` |
| `sandori/login/messages/messages_{ko,en}.properties` | `priv*`, `termsText` |

- 쓰는 화면: 가입 폼 `register.ftl`, 소셜 첫 가입 `idp-review-user-profile.ftl`, `handol-app` 의 `consents.ftl`·`terms.ftl`.
- 받는 항목 자체가 바뀌면 realm 의 User profile 설정도 확인한다.
- 카카오 가입의 동의 문구는 카카오싱크 서비스 약관에 등록돼 있으므로 카카오 쪽도 고친다.
- 반영 후 `kc-gzip-cache` 삭제와 Keycloak 재시작이 필요하다(「운영 적용 절차」3번).

## 운영 적용 절차

1. 테마를 배포한다. 서브모듈을 갱신하면 `./sandol_user_service/web/keycloak-theme`가 컨테이너의 `/opt/keycloak/themes`에 마운트된다.
2. Admin Console에서 설정한다.
   - Clients -> `handol-app` -> Settings -> Login settings -> Login theme = `handol-app` (웹용으로 `handol`을 쓰는 다른 client는 그대로 둔다)
   - Clients -> `sandol-kakao-bot` -> Login theme = `sandori` (비워 두면 realm 기본값을 따른다)
   - Realm settings -> Themes의 Login theme(realm 기본값)은 바꾸지 않는다.
3. 테마 캐시를 지우고 Keycloak을 재시작한다. 재시작만 하면 브라우저에 옛 CSS가 남는다.

```bash
docker exec keycloak rm -rf /opt/keycloak/data/tmp/kc-gzip-cache
docker restart keycloak
```

## 계정 작업 화면

- 탈퇴 확인·프로필/이메일 수정·로그아웃·계정 연결·OTP·인증 수단 삭제·패스키·복구 코드·아이디/비밀번호 분리 로그인·권한 동의 화면(17개)은 `handol` 에 있고 `handol-app` 은 상속한다(`login-update-profile`·`logout-confirm` 은 앱 전용 파일).
- Keycloak 26.8.1 base 템플릿의 form action·input name·hidden 필드·script 를 그대로 둔다. Keycloak 을 올리면 base 와 다시 대조한다.
- 공통 틀은 `parts.ftl` 의 `frame`, 「다른 기기에서 로그아웃」 체크박스는 `password-commons.ftl` 이다.

## kcadm 예시

값은 placeholder다. 관리자 비밀번호는 환경 변수로 넘기고 명령 줄에 적지 않는다.

```bash
docker exec -e KC_ADMIN_PW keycloak sh -c '
  /opt/keycloak/bin/kcadm.sh config credentials --server http://localhost:8080/auth \
    --realm master --user <admin-user> --password "$KC_ADMIN_PW"
  APP_ID=$(/opt/keycloak/bin/kcadm.sh get clients -r <realm> -q clientId=handol-app --fields id --format csv --noquotes)
  BOT_ID=$(/opt/keycloak/bin/kcadm.sh get clients -r <realm> -q clientId=sandol-kakao-bot --fields id --format csv --noquotes)
  /opt/keycloak/bin/kcadm.sh update clients/$APP_ID -r <realm> -s attributes.login_theme=handol-app
  /opt/keycloak/bin/kcadm.sh update clients/$BOT_ID -r <realm> -s attributes.login_theme=sandori
'
```

되돌리기: 아래 「handol-app 테마」 절의 롤백을 따른다.

## handol-app 테마

- 부모 `handol`은 수정하지 않는다. `handol-app/login/`에는 바뀐 템플릿·CSS·JS·메시지만 있고 나머지는 상속한다.
- 화면 구성: 로그인(소셜·시작화면·로그인 상태 유지 없음, 뒤로 화살표 없음), 회원가입 1→2단계(같은 form, 2단계에서 동의 3개), 비밀번호 찾기, 정보 확인·계정 연결·약관·로그아웃·안내.
- 나이 확인「만 14세 이상입니다(필수)」을 받고, 필수 동의 3개(이용약관·개인정보 수집·이용·국외 이전)는 서버에 `termsAccepted` 하나로 합쳐 보낸다(3개 모두 체크해야 값이 전송됨). user profile 속성은 추가하지 않는다.
- handol-app 의 약관·처리방침·국외 이전 안내 주소는 `handol-app/login/theme.properties`의 `termsUrl`, `privacyPolicyUrl`, `overseasTransferUrl` 세 줄만 고치면 된다.
- 오류·안내 문구가 구분해 보여 주는 범위는 Keycloak base 테마와 같다. 잘못된 입력·사용자 없음·임시/영구 잠김(`invalidUserMessage`, `accountTemporarilyDisabledMessage`, `accountPermanentlyDisabledMessage`)은 「아이디 또는 비밀번호가 맞지 않아요.」 한 문구, 비활성 계정(`accountDisabledMessage`)·`invalidUsernameMessage`·`invalidPasswordMessage`는 base처럼 별도 문구다. 세션 만료 문구는 한돌이 말투로 바꿨다.
- 앱 client 요건: public client, Standard flow, PKCE S256 필수, redirect URI `app.handol.student://oauthredirect`·`kr.sandori.handori://oauthredirect`, offline_access 허용.

### 적용

```bash
# 서브모듈 갱신 후 테마 캐시를 지우고 재시작
docker exec keycloak rm -rf /opt/keycloak/data/tmp/kc-gzip-cache
docker restart keycloak
# client 의 Login theme 을 handol-app 으로 (위 kcadm 예시에서 attributes.login_theme=handol-app)
```

### 롤백

`handol-app` client 의 `attributes.login_theme`을 이전 값 `handol`로 되돌리고 캐시를 지운 뒤 재시작한다(`login_theme`을 비우면 realm 기본 `sandori`가 적용되므로 앱에는 맞지 않는다). 테마 디렉터리를 지워도 되며 다른 client 화면에는 영향이 없다.
