# Cakewalk Korean Translator

Cakewalk/Sonar의 메뉴, 버튼, 설정, 오디오/MIDI 용어를 한국어로 번역할 때 쓰는 로컬 Codex 플러그인입니다.

중요: 이 플러그인은 Cakewalk 본체 UI를 직접 바꾸는 VST 플러그인이 아닙니다. VST/오디오 플러그인은 호스트 앱인 Cakewalk의 메뉴와 대화상자 리소스를 교체할 수 없습니다. 대신 Codex에서 번역을 도와주는 스킬과, Cakewalk 옆에 띄워 쓰는 작은 Windows 용어 검색 도구를 제공합니다.

## 구성

- `.codex-plugin/plugin.json`: Codex 플러그인 메타데이터
- `skills/cakewalk-ko-translator/SKILL.md`: Cakewalk/Sonar UI 번역 규칙
- `assets/cakewalk-ko-glossary.csv`: 기본 한국어 용어집
- `scripts/Start-CakewalkKoHelper.ps1`: 작은 Windows 번역 도우미

## 번역 도우미 실행

PowerShell에서 아래 명령을 실행하세요.

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Users\jjiwo\Documents\Codex\2026-05-09\cakewalk\plugins\cakewalk-translator\scripts\Start-CakewalkKoHelper.ps1"
```

도우미 창은 항상 위에 떠 있도록 시작합니다. Cakewalk에서 모르는 영어 용어를 보이면 검색창에 입력하거나, 텍스트를 복사한 뒤 `Clipboard` 버튼을 누르세요. 결과를 더블클릭하면 한국어 번역이 클립보드에 복사됩니다.

## Codex에서 쓰는 방법

이 플러그인을 Codex 플러그인 경로에 등록한 뒤 다음처럼 요청하면 됩니다.

```text
Cakewalk의 "Track View", "Input Echo", "Bounce to Track"을 한국어 UI 문구로 번역해줘.
```

권장 번역 톤은 짧고 실무적인 DAW UI 문구입니다. 예를 들어 `Track View`는 `트랙 보기`, `Input Echo`는 `입력 모니터링`, `Bounce to Track`은 `트랙으로 바운스`를 기본으로 씁니다.

## 실제 Cakewalk 언어 변경

Cakewalk/Sonar 자체의 표시 언어는 앱 안에서 `Edit > Preferences > Customization - Display`의 `Language`에서 변경하는 방식입니다. 한국어가 공식 언어 목록에 없다면 이 플러그인만으로 본체 UI를 완전히 한국어화할 수는 없습니다.
