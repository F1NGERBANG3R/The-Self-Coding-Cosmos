---
cover_recommendation:
  dimensions: 1600x2400
  format: jpg
  path: cover/cover.jpg
  notes:
    - Keep title legible at thumbnail size.
    - Reserve safe margins for retailer cropping.
integration:
  local_build: COVER_IMAGE=cover/cover.jpg scripts/build.sh
  ci_behavior: Workflow uses the cover when present and skips it when absent.
---
