/* Sony Film • A6400 Tab 7. Display only, optional simplified Chinese.
 * Required Notice: Copyright 2026 A6400 Extra-Menu contributors.
 * PolyForm Noncommercial 1.0.0, see LICENSE and NOTICE.
 */
#ifndef SONY_FILM_UI_H
#define SONY_FILM_UI_H

/* Fixed-width cells avoid writable buffers and pointer relocations.
 * Indices match the original stock slot and the ten built-in films. */
static const char sf_cn_names[][16] = {
    "原色", "柯达人像400", "夜景800T", "富士Provia",
    "柯达金", "柯达Tri-X", "经典正片", "爱克发100",
    "宝丽来669", "富士Acros", "宝丽来PX680+"
};

static inline const char *sf_cn_title(unsigned slot) {
    static const char titles[8][16] = {
        "胶片模拟", "微调  1/7", "微调  2/7", "微调  3/7",
        "微调  4/7", "微调  5/7", "微调  6/7", "微调  7/7"
    };
    return titles[slot < 8 ? slot : 0];
}

/* Names from the card go to a UTF-8 label. A truncated or mixed-encoding
 * name gets a translated fallback while the saved LUT name stays as-is. */
static inline int sf_readable_name(const volatile char *name, unsigned capacity) {
    if (capacity == 0u || name[0] == '\0') return 0;
    unsigned pos = 0;
    while (pos < capacity) {
        unsigned lead = (unsigned char)name[pos++];
        if (lead == 0u) return 1;
        if (lead < 0x20u || lead == 0x7fu) return 0;
        if (lead < 0x80u) continue;
        unsigned count, scalar, minimum;
        if (lead >= 0xc2u && lead <= 0xdfu) {
            count = 1u; scalar = lead & 0x1fu; minimum = 0x80u;
        } else if (lead >= 0xe0u && lead <= 0xefu) {
            count = 2u; scalar = lead & 0x0fu; minimum = 0x800u;
        } else if (lead >= 0xf0u && lead <= 0xf4u) {
            count = 3u; scalar = lead & 0x07u; minimum = 0x10000u;
        } else {
            return 0;
        }
        if (count >= capacity - pos) return 0;
        for (unsigned i = 0; i < count; i++) {
            unsigned tail = (unsigned char)name[pos++];
            if ((tail & 0xc0u) != 0x80u) return 0;
            scalar = (scalar << 6) | (tail & 0x3fu);
        }
        if (scalar < minimum || scalar > 0x10ffffu ||
            (scalar >= 0xd800u && scalar <= 0xdfffu)) return 0;
    }
    return 0;
}

static inline int sf_display_step(int value) {
    return (value >= -3 && value <= 3) ? value : 0;
}

static inline unsigned sf_strength_index(unsigned strength) {
    return (strength < 4u) ? strength : 0u;
}

/* Use the existing orange line to show the selected parameter AND value.
 * The native controls below remain visible, with no new key bindings. */
static inline const char *sf_cn_caption(int slot, const int vals[6], unsigned strength) {
#define SF_STEPS(t) { t "  -3", t "  -2", t "  -1", t "   0", t "  +1", t "  +2", t "  +3" }
    static const char steps[6][7][16] = {
        SF_STEPS("对比度"), SF_STEPS("阴影"), SF_STEPS("饱和度"),
        SF_STEPS("高光"), SF_STEPS("冷暖"), SF_STEPS("色调")
    };
#undef SF_STEPS
    static const char power[4][16] = {
        "强度  100%", "强度  75%", "强度  50%", "强度  25%"
    };
    if (slot == 7) return power[strength];
    if (slot < 1 || slot > 6) return "上下选片  右键微调";
    return steps[slot-1][vals[slot-1]+3];
}
#endif
