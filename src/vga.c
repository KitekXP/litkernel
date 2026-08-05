#include <stdint.h>

volatile uint16_t* const vga = (volatile uint16_t*)0xB8000;

struct vga_cursor {
    uint8_t x;
    uint8_t y;
    uint8_t attribute;
    bool visible;
};

void vga_putc(char c, uint8_t attribute, struct vga_cursor *cur) {
    vga[(cur->y * VGA_WIDTH + cur->x) - 1] = ((volatile uint8_t)attribute << 8) | (uint8_t)c;
    if (cur->visible) {
        vga[(cur->y * VGA_WIDTH + cur->x)] = ((volatile uint8_t)attribute << 8) | (uint8_t)'█';
    }
}

char vga_getc(struct vga_cursor *cur) {
    return (char)(vga[(cur->y * VGA_WIDTH + cur->x) - 1] & 0xFF);
}