---
name: cakewalk-ko-translator
description: Translate Cakewalk/Sonar DAW interface text, menu labels, dialog strings, and music-production terms into natural Korean.
---

# Cakewalk Korean Translator

Use this skill when the user wants Cakewalk, Cakewalk Sonar, or Cakewalk by BandLab UI text translated into Korean. This skill is for terminology and wording assistance; a VST plugin cannot replace the host application's own menus, dialogs, or resource strings.

## Translation Style

- Keep the product name `Cakewalk` or `Cakewalk Sonar` in English unless the user explicitly asks for transliteration.
- Use concise Korean suitable for menus and buttons.
- Prefer familiar Korean DAW terminology over literal translation.
- Keep common technical abbreviations such as `MIDI`, `VST`, `ASIO`, `ARA`, `FX`, `CPU`, `dB`, and `BPM`.
- For labels, avoid full sentences unless the English string is already explanatory.
- For warnings and dialogs, use polite but compact Korean: `...하시겠습니까?`, `...할 수 없습니다.`, `...이 필요합니다.`

## Core Glossary

| English | Korean |
| --- | --- |
| Track | 트랙 |
| Audio Track | 오디오 트랙 |
| MIDI Track | MIDI 트랙 |
| Instrument Track | 악기 트랙 |
| Bus | 버스 |
| Clip | 클립 |
| Take Lane | 테이크 레인 |
| Automation Lane | 오토메이션 레인 |
| Track View | 트랙 보기 |
| Console View | 콘솔 보기 |
| Piano Roll View | 피아노 롤 보기 |
| Staff View | 악보 보기 |
| Event List | 이벤트 목록 |
| Inspector | 인스펙터 |
| Browser | 브라우저 |
| Control Bar | 컨트롤 바 |
| MultiDock | 멀티독 |
| ProChannel | ProChannel |
| Preferences | 환경 설정 |
| Project | 프로젝트 |
| Template | 템플릿 |
| Export | 내보내기 |
| Import | 가져오기 |
| Bounce | 바운스 |
| Freeze | 프리즈 |
| Archive | 보관 |
| Arm for Record | 녹음 대기 |
| Input Echo | 입력 모니터링 |
| Snap | 스냅 |
| Quantize | 퀀타이즈 |
| Loop | 루프 |
| Marker | 마커 |
| Tempo | 템포 |
| Metronome | 메트로놈 |
| AudioSnap | AudioSnap |
| Plugin | 플러그인 |
| Soft Synth | 소프트 신스 |
| Effect | 이펙트 |
| Send | 센드 |
| Gain | 게인 |
| Pan | 팬 |
| Mute | 음소거 |
| Solo | 솔로 |
| Record | 녹음 |
| Playback | 재생 |
| Latency | 지연 시간 |
| Driver Mode | 드라이버 모드 |
| Sample Rate | 샘플 레이트 |
| Bit Depth | 비트 심도 |

## Wording Rules

1. Translate `View` as `보기` for named windows: `Track View` -> `트랙 보기`.
2. Translate `Pane` as `창` or `패널` depending on space. Use `창` for user-facing UI labels.
3. Translate `Enable/Disable` as `사용/사용 안 함` in settings.
4. Translate `Show/Hide` as `표시/숨기기`.
5. Translate `Open/Close` as `열기/닫기`.
6. Translate `Apply` as `적용`, `Cancel` as `취소`, `OK` as `확인`.
7. Use `내보내기` for export and `가져오기` for import.
8. Use `오디오` rather than `음성` unless the context is specifically voice/vocal.
9. Use `클립` for timeline objects and `파일` only for disk files.
10. When uncertain, provide a short note explaining the term choice.

## Response Pattern

For a term list, return a compact table:

| 원문 | 번역 | 메모 |
| --- | --- | --- |

For a single UI string, return:

`원문` -> `번역`

Then add one brief note only if the term has an important DAW-specific nuance.
