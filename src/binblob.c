#include <stdio.h>

#include "binblob.h"

int init(void)
{
	printf("init\n");
	return 0;
}

int work(void)
{
	printf("work()\n");
	return 1;
}

int clean(void)
{
	printf("clean()\n");
	return 2;
}
