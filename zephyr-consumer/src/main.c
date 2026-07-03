#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

#include "binblob.h"

int main(void)
{
	printk("init():  %d\n", init());
	printk("work():  %d\n", work());
	printk("clean(): %d\n", clean());

	return 0;
}
