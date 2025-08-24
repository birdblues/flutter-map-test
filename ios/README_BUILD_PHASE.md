# iOS Build Phase 설정 가이드

## .env 파일 자동 로드를 위한 Build Phase 추가

iOS에서 .env 파일의 환경변수를 자동으로 로드하려면 다음 단계를 따르세요:

### 1. Xcode에서 프로젝트 열기
```bash
open ios/Runner.xcworkspace
```

### 2. Build Phase 추가
1. Xcode에서 `Runner` 프로젝트 선택
2. `Runner` 타겟 선택
3. `Build Phases` 탭 클릭
4. `+` 버튼 클릭 → `New Run Script Phase` 선택

### 3. 스크립트 설정
새로 생성된 Run Script Phase에서:

**Name:** `Load Environment Variables`

**Script:**
```bash
# Load .env file and generate xcconfig
"$SRCROOT/scripts/load_env_to_xcconfig.sh"
```

**Input Files:** (없음)
**Output Files:**
```
$(SRCROOT)/Flutter/GeneratedEnv.xcconfig
```

### 4. 순서 조정
- Run Script Phase를 `Dependencies` 다음, `Compile Sources` 이전으로 이동

### 5. 빌드 테스트
- `Product` → `Clean Build Folder` (Cmd+Shift+K)
- `Product` → `Build` (Cmd+B)

## 작동 원리

1. 빌드 시 스크립트가 `.env` 파일을 읽음
2. `ios/Flutter/GeneratedEnv.xcconfig` 파일을 자동 생성
3. 이 파일이 `Env.xcconfig`에 포함됨
4. API 키가 Info.plist에 자동으로 주입됨

## 주의사항

- `.env` 파일이 프로젝트 루트에 있어야 함
- `GeneratedEnv.xcconfig`는 Git에 커밋하지 않음 (.gitignore에 추가됨)
- 환경변수 변경 시 Clean Build 필요

## 문제 해결

### 빌드 실패 시
1. `.env` 파일 존재 확인
2. 스크립트 권한 확인: `chmod +x ios/scripts/load_env_to_xcconfig.sh`
3. Build Phase 순서 확인
4. Clean Build 후 재빌드