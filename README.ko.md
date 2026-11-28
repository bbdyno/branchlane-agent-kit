# Branchlane Agent Kit

여러 코딩 에이전트를 한 저장소에서 서로 부딪히지 않게 돌리고, 반영하기 전에 결과를 검토합니다.

[Branchlane](https://bbdyno.github.io/Branchlane-Page/ko/)은 Mac용 네이티브 Git 클라이언트입니다. 이 키트는 Claude Code, Codex, 그 밖의 MCP 클라이언트를 Branchlane에 연결합니다.

[English](README.md)

## 에이전트가 얻는 것

- **일 하나에 Lane 하나.** 브랜치와 폴더가 따로라서 두 에이전트가 같은 작업 폴더를 고치지 않습니다.
- **미리 알림.** 다른 에이전트나 main이 바꾸는 줄을 커밋 전에 알려 줍니다.
- **낡으면 드러나는 증거.** 테스트 결과는 실행한 그 내용에서만 유효합니다.
- **데이터로 보는 충돌**(Branchlane 2.4). 공통 조상, 양쪽 내용, 앞뒤 줄을 부분마다 보고 풉니다.
- **결정은 사람이.** 푸시와 기록 다시 쓰기는 요청하게 하고, 검토는 파일과 헝크 단위로 합니다.

모두 내 Mac 안에서 실행됩니다. 계정도, 저희 서버도 없습니다.

> **버전 안내.** `lane_take_in`, `lane_conflicts`, `lane_resolve`는 Branchlane 2.4부터 쓸 수 있습니다. 나머지는 2.3에서도 동작하고, 2.3에서는 충돌 스킬이 일반 Git으로 풉니다.

## 설정

Branchlane Pro가 필요합니다. 설정 > 에이전트에서 **에이전트 연결 허용**을 켜고 **에이전트 추가**를 고른 뒤 Claude Code 줄을 복사합니다. 에이전트마다 토큰이 따로 생기고, 저장소 하나로 제한하거나 다른 에이전트에 영향 없이 지울 수 있습니다. `Bearer` 뒤가 토큰입니다. 아래 플러그인을 쓴다면 그 줄은 실행하지 말고, 토큰을 에이전트가 읽을 수 있게 합니다.

```bash
export BRANCHLANE_TOKEN="여기에 토큰을 붙여 넣으세요"
```

셸 프로필이나 비밀 값을 보관하는 곳에 두세요. 커밋하지 마세요.

### Claude Code

```bash
claude plugin marketplace add bbdyno/branchlane-agent-kit
claude plugin install branchlane@branchlane
```

MCP 서버, 스킬 두 개, Lane 안에서 턴이 끝날 때마다 남기는 체크포인트가 들어갑니다.

### Codex

[codex/config.toml](codex/config.toml)을 `~/.codex/config.toml`에, [codex/AGENTS.snippet.md](codex/AGENTS.snippet.md)를 저장소의 `AGENTS.md`에 더합니다.

### 그 밖의 MCP 클라이언트

[clients/mcp.json](clients/mcp.json)은 이 형식을 읽고 환경 변수를 펼치는 클라이언트에서 씁니다. 나머지는 주소와 `Authorization` 헤더를 직접 넣습니다.

## 써 보기

> 동기화 엔진에 재시도를 더하는 Branchlane Lane을 시작해. 테스트를 돌리고 검토를 요청해.

그다음 Branchlane에서 Lane을 열어 바뀐 내용, 그 내용에서 실행한 검사, 뺄 부분을 봅니다.

## 참고

- [도구](docs/tools.md)
- [개발자 문서](https://bbdyno.github.io/Branchlane-Page/ko/developers/)

## 라이선스

Apache-2.0. Branchlane의 이름과 아이콘은 포함하지 않습니다.
