draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(fnt_small);

draw_set_color(C_LIME2)
draw_rectangle(x-4, y-4, x+102, y+24, false);

draw_set_color(C_BLACK2);
draw_rectangle(x-4, y-4, x+102, y+24, true);
draw_rectangle(x-5, y-5, x+103, y+25, true);

draw_text(x+2, y-1, text);