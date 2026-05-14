  .PHONY: dev build deploy

  RPI_HOST ?= robot@192.168.0.93
  REMOTE_PATH ?= /home/robot/kkasprzyk-eu/

  dev:
	env -u is_vim npm run dev

  build:
	npm run build

  deploy: build
	rsync -az --delete dist/ $(RPI_HOST):$(REMOTE_PATH)
