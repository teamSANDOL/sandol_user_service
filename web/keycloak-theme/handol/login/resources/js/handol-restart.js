/* 쿠키 오류 화면에서 로그인을 한 번 자동으로 다시 시작한다.
   메일 인증·비밀번호 설정을 다른 브라우저에서 끝내면 서버의 인증 세션이 사라져, 원래 창의 "계속하기"가 cookie_not_found 가 된다.
   원래 인가 요청 주소(state·PKCE 포함)를 창에 저장했다가 다시 열면 앱 수정 없이 로그인이 이어진다. */
(function () {
    'use strict';

    var URL_KEY = 'handolAuthRequestUrl';
    var AT_KEY = 'handolAuthRestartedAt';
    var LOOP_GUARD_MS = 60000;
    // 이 시간 안에 이동하지 못하면 안내를 걷고 원래 오류 화면("다시 시도")을 보여 준다.
    var NOTICE_TIMEOUT_MS = 15000;
    var root = document.documentElement;
    var RESTARTING = 'handol-restarting';

    function showError() {
        root.classList.remove(RESTARTING);
    }

    try {
        // 저장 대상은 우리 Keycloak 의 인가 엔드포인트뿐이다. redirect_uri 검증은 Keycloak 이 다시 한다.
        if (/\/protocol\/openid-connect\/auth$/.test(location.pathname)) {
            sessionStorage.setItem(URL_KEY, location.href);
        }
        var saved = sessionStorage.getItem(URL_KEY);
        if (!saved || Date.now() - Number(sessionStorage.getItem(AT_KEY)) < LOOP_GUARD_MS) {
            return;
        }
        var url = new URL(saved);
        // 가입은 이미 끝났으므로 가입 화면이 아니라 로그인 화면으로 연다.
        if (url.searchParams.get('prompt') === 'create') {
            url.searchParams.delete('prompt');
        }
        // 첫 그리기 전(head)에 정해야 오류 문구가 보이지 않는다. 쿠키 오류가 아닌 화면에는 아무 영향이 없다.
        root.classList.add(RESTARTING);
        setTimeout(showError, NOTICE_TIMEOUT_MS);
        document.addEventListener('DOMContentLoaded', function () {
            if (!document.getElementById('kc-cookie-not-found')) {
                return;
            }
            try {
                sessionStorage.setItem(AT_KEY, String(Date.now()));
                location.replace(url.href);
            } catch (e) {
                showError();
            }
        });
    } catch (e) { /* 저장소를 못 쓰면 오류 화면을 그대로 둔다 */ }
})();
