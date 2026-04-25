# toka-regex: Makefile for manual build
# 
# 注意: `toka run` / `toka build` 暂不可用，因为:
#   - 预装 tokac 是 x86_64 二进制 (Apple Silicon Bad CPU type)
#   - 本地编译 tokac 带 -O3 有 LLVM physreg bug
# 以下用本地 tokac 无优化编译，能正常跑

TOKAC  = /Users/zhyi/TEMP/lumicore-demo/toka-lib/toka-source/build/bin/tokac
TOKA_LIB = /Users/zhyi/TEMP/lumicore-demo/toka-lib/toka-source/lib
TOKA_REGEX = /Users/zhyi/TEMP/lumicore-demo/toka-lib/toka-regex

.PHONY: all build demo clean run

all: build

build: target/debug/regex

target/debug/regex: src/main.tk regex.tk
	mkdir -p target/debug
	$(TOKAC) \
		-I$(TOKA_LIB) \
		-I$(TOKA_REGEX) \
		-o target/debug/regex \
		regex.tk src/main.tk

demo: demo/demo
	./demo/demo

demo/demo: demo/demo.tk regex.tk
	$(TOKAC) \
		-I$(TOKA_LIB) \
		-I$(TOKA_REGEX) \
		-o demo/demo \
		regex.tk demo/demo.tk

run: build
	./target/debug/regex

clean:
	rm -rf target demo/demo demo/demo.ll regex.ll
