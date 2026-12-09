ENTRY(Reset_Handler)

MEMORY
{
 FLASH(rx):ORIGIN =0x08000000,LENGTH =1024K
 SRAM(rwx):ORIGIN =0x20000000,LENGTH =128K
}

__max_heap_size = 0x400;  /*symbol declaration*/
__max_stack_size = 0x200; /*symbol declaration*/

SECTIONS
{
 .text :
 {
	*(.vector_handlers)
	*(.text)
	*(*.text.*)
	*(.rodata)
	*(*.rodata.*)
	. = ALIGN(4);       /* ALIGN the location counter with word boundary */
	end_of_text = .; /*Store the updated location counter into end_of_text symbol*/
 }> FLASH
 
 _loadaddr_data = LOADADDR(.data);
  .data :
 {
    start_of_data = .; /*Store the updated location counter into start_of_data symbol*/
	*(.data)
	*(*.data.*)
	. = ALIGN(4);       /* ALIGN the location counter with word boundary */
	end_of_data = .; 
 }> SRAM AT> FLASH
 
 .bss :
 {
  start_of_bss = .;
  __bss_start__ = start_of_bss;
  *(.bss)
  *(*.bss.*)
  . = ALIGN(4);       /* ALIGN the location counter with word boundary */
  end_of_bss = .;
  __bss_end__ = end_of_bss;
 . = ALIGN(4);       /* ALIGN the location counter with word boundary */
  _end = .;
 }> SRAM 
 
}