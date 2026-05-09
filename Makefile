.PHONY: all clean init

all: resume-cn.pdf

init:
	if [ ! -f resume-private/private_info.json ]; then \
		mkdir -p resume-private; \
		echo '{"name_cn":"姓名","phone":"+86 12345678901"}' > resume-private/private_info.json; \
	fi

clean:
	rm -f resume-cn.pdf

resume-cn.pdf: resume-cn.typ style.typ fontawesome.typ
	typst compile resume-cn.typ resume-cn.pdf
