# teamux

여러 Claude Code Agent를 팀으로 묶어 tmux에서 운영하는 도구입니다. 픽셀 아트 화면(TUI)에서 팀을 보고, Slack으로도 대화할 수 있습니다.

- **회의실**: 모든 팀의 리더와 한곳에서 이야기합니다. `@팀이름`으로 부르면 그 팀의 리더만 답합니다.
- **비서실**: 모든 팀의 토큰 사용량과 밀린 일을 살펴 알려 주고, 고칠 일을 권합니다. 비서를 두지 않아도 `teamux checkup`으로 토큰을 쓰지 않고 점검할 수 있습니다.

## 설치 (Apple Silicon Mac, macOS 12 이상)

```
brew tap onsidequest/tap
brew install onsidequest/tap/teamux
```

tmux는 함께 설치됩니다. 이름을 줄이지 않고 그대로 쓰세요. `brew install teamux`처럼 줄이면 `Refusing to load formula`라며 멈출 수 있습니다. 그때는 `brew trust onsidequest/tap`을 실행하고 다시 설치하세요.

Debian과 Ubuntu에서는 [apt 저장소](https://github.com/onsidequest/apt)로 설치하세요.

[Claude Code](https://code.claude.com)를 따로 설치하고 로그인해야 합니다.

## 시작하기

```
teamux team create myteam --dir <작업 폴더>
teamux
```

- Claude에게 팀 관리를 맡기려면: 평소 쓰는 Claude에게 "teamux로 팀 만들어 줘"처럼 말하세요. 필요한 skill은 `teamux`를 처음 실행할 때 `~/.claude/skills`에 자동으로 설치되고 새 버전에서 갱신됩니다. 팀 관리(`teamux`), 보고서 쓰기(`teamux-report`), 한국어 교정(`teamux-korean`) 세 개입니다. 직접 고친 skill은 덮어쓰지 않습니다. 자동 설치 끄기: `teamux install-skill --off`, 다시 설치: `teamux install-skill`
- 비서실 만들기: `teamux office create` (비서도 Claude 토큰을 씁니다)
- Slack 연결: `teamux messenger add slack`

팀원은 매번 승인을 기다리지 않고 일합니다(Claude Code의 `auto` 모드가 기본). 맡길 폴더를 확인하고 쓰세요.

## 사용 조건

실행 파일만 배포합니다. 설치해서 사용할 수 있지만, 재배포하거나 고쳐서 배포할 수 없습니다. 아무런 보증 없이 제공합니다.
안에 든 한국어 사전 자료(국립국어원 한국어기초사전)에는 이 조건 대신 CC BY-SA 2.0 KR이 적용됩니다.
포함된 외부 라이브러리의 라이선스는 `THIRD-PARTY-LICENSES.txt`에 있습니다.
