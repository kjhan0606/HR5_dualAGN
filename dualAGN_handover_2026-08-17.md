# DualAGN 작업 이관 문서 (to /home/kjhan/BACKUP/HR5_dualAGN)

작성일: 2026-08-17  
작성자: Codex + 사용자 워크플로(연속 작업 이관)

## 목적
dualAGN 관련 코드/스크립트/실험 자산을 `FDM_SINK_MERGE` 하위 작업 공간에서 분리해
새 저장소 `/home/kjhan/BACKUP/HR5_dualAGN`로 이동한다.

## 최종 이관 대상 (현재 포함)
- `FDM_TOY/`  
  - dualAGN 관련 파이프라인/설정/테스트/스크립트/서브그리드 분석 코드
  - 현재 상태: 코드와 작업 히스토리 전용 워크트리(소스 기준)만 이동
- `HR5_JKAS_PAPER/`  
  - 논문 소스(`main.tex`, `references.bib`, `figures/`, 스타일 파일 등)
- `lagRamses_patch/`  
  - `sink_particle` ledger hardening 패치들, lagRamses 적용용 Fortran patch 파일
- `section4_four_way_comparison.pdf`
- `section5_four_way_comparison.pdf`
- `dualAGN_handover_2026-08-17.md` (이 문서)
- `FDM_TOY/docs/project_links.md` (project + Overleaf Git URLs)

## 제외 대상
- Subgrid 작업물과 연계 코드
  - `fdm_sink_merge/`
  - `FDM_SUBGRID_PAPER/`
  - 기타 subgrid 전용 산출물은 이 저장소에 넣지 않음

## 현재 Git 상태
- 새 저장소: `/home/kjhan/BACKUP/HR5_dualAGN`
- 원격: `https://github.com/kjhan0606/HR5_dualAGN.git`
- 브랜치: `main` (초기 빈 상태에서 초기 커밋 예정)
- 현재 반영 커밋: 아래 단계에서 새로 생성됨

## Overleaf Git 레포지토리(이관 정보)
- FDM subgrid Physics Letters B Overleaf: `https://git@git.overleaf.com/6a79f2aacfe4c6c591e4e905`
- FDM + PTA Overleaf: `https://git@git.overleaf.com/6a77bf12054325b31fc191eb`
- HR5 SMBH JKAS Overleaf: `https://git@git.overleaf.com/6a77ce30054325b31fc4c8bd`

참고: 코드 레포와 Overleaf 레포는 리모트 연결을 분리 운영한다. Overleaf는 문서 초안/figure/paper 빌드용 산출물 동기화용이다.

## 향후 작업 인수인계
- 이 저장소는 dualAGN 작업 분리를 위한 출발점으로 사용
- 필요 시 `lagRamses` 패치 적용은 `/home/kjhan/BACKUP/lagRamses` 원본 checkout과 병행
- Subgrid(예: AGENTS의 fdm_subgrid, fdm_sink_merge)은 별도 저장소 정책 유지
- 장기 실행 후처리/큐 관련 산출물은 원래 GPFS 경로에서 계속 추적(이 저장소와 분리)
