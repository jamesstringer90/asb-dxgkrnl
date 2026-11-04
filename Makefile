KDIR    ?= /lib/modules/$(shell uname -r)/build
PWD     := $(shell pwd)
INSTDIR ?= /lib/modules/$(shell uname -r)/updates/dxgkrnl

all:
	$(MAKE) -C $(KDIR) M=$(PWD)/src modules

clean:
	$(MAKE) -C $(KDIR) M=$(PWD)/src clean

install: all
	install -d $(INSTDIR)
	install -m 0644 src/dxgkrnl.ko $(INSTDIR)/
	depmod -a $(shell uname -r)

.PHONY: all clean install
