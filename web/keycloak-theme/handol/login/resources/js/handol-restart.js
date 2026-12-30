/* 쿠키 오류 화면에서 로그인을 한 번 자동으로 다시 시작한다.
   메일 인증·비밀번호 설정을 다른 브라우저에서 끝내면 서버의 인증 세션이 사라져, 원래 창의 "계속하기"가 cookie_not_found 가 된다.
   원래 인가 요청 주소(state·PKCE 포함)를 창에 저장했다가 다시 열면 앱 수정 없이 로그인이 이어진다. */
(function () {
    'use strict';

    var URL_KEY = 'handolAuthRequestUrl';
    var AT_KEY = 'handolAuthRestartedAt';
    var LOOP_GUARD_MS = 60000;

    try {
        // 저장 대상은 우리 Keycloak 의 인가 엔드포인트뿐이다. redirect_uri 검증은 Keycloak 이 다시 한다.
        if (/\/protocol\/openid-connect\/auth$/.test(location.pathname)) {
            sessionStorage.setItem(URL_KEY, location.href);
        }
        document.addEventListener('DOMContentLoaded', function () {
            var saved = sessionStorage.getItem(URL_KEY);
            if (!saved || !document.getElementById('kc-cookie-not-found') ||
                    Date.now() - Number(sessionStorage.getItem(AT_KEY)) < LOOP_GUARD_MS) {
                return;
            }
            var url = new URL(saved);
            // 가입은 이미 끝났으므로 가입 화면이 아니라 로그인 화면으로 연다.
            if (url.searchParams.get('prompt') === 'create') {
                url.searchParams.delete('prompt');
            }
            sessionStorage.setItem(AT_KEY, String(Date.now()));
            location.replace(url.href);
        });
    } catch (e) { /* 저장소를 못 쓰면 오류 화면을 그대로 둔다 */ }
})();
