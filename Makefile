example:
	pandoc example.md \
	--from markdown \
	--to pdf \
	--pdf-engine=xelatex \
	--lua-filter=assets/filters/peda_blocks.lua \
	--lua-filter=assets/filters/peda_tables.lua \
	-o example.pdf