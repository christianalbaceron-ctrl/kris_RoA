// ============================================================
//  SCRIPTS_EXTRA.gml  -  codigo para pegar en los scripts del personaje
//  (init.gml, update.gml, hit_player.gml y el script donde se dibuja el alma)
//  Estos scripts NO estaban entre los archivos subidos, asi que
//  pega cada bloque en el archivo indicado (o fusionalo con el que ya tengas).
// ============================================================


// ------------------------------------------------------------
//  1) SALTOS INFINITOS
// ------------------------------------------------------------
// --- init.gml ---
max_djumps = 9999;

// --- update.gml (al principio; asegura que nunca se gasten) ---
djumps = 0;


// ------------------------------------------------------------
//  2) EXPLOSIONES EN EL ATAQUE FUERTE (fstrong y fstrong_2)
//     El hitbox infinito esta muy lejos del rival, y el juego pone el efecto
//     visual "entre el hitbox y el rival", asi que lo generamos a mano
//     justo encima del rival golpeado.
// --- hit_player.gml ---
// ------------------------------------------------------------
var _cx = floor(hit_player_obj.x);
var _cy = floor(hit_player_obj.y - hit_player_obj.char_height / 2);

if (my_hitboxID.attack == AT_FSTRONG) {
    if (my_hitboxID.hbox_num <= 4) {
        spawn_hit_fx(_cx, _cy, 270);                 // explosion pequena en cada golpe multiple
    } else if (my_hitboxID.hbox_num == 5) {
        spawn_hit_fx(_cx, _cy, 143);                 // explosion grande
        create_hitbox(AT_FSTRONG, 6, _cx, _cy);      // hitbox de explosion (area)
    }
}
if (my_hitboxID.attack == AT_FSTRONG_2 && my_hitboxID.hbox_num <= 2) {
    spawn_hit_fx(_cx, _cy, 143);
    create_hitbox(AT_FSTRONG_2, 3, _cx, _cy);
}
// (la explosion es hbox 6 / hbox 3, asi que no se vuelve a disparar a si misma)


// ------------------------------------------------------------
//  3) ALMA ENORME - parte visual
//     La hitbox ya mide 1200x1200 (fspecial.gml) y la descarga 1300x1300
//     (nspecial.gml). Si el sprite del alma se dibuja con draw_sprite_ext
//     (en draw.gml / post_draw.gml / el articulo del alma), multiplica su escala:
// ------------------------------------------------------------
// soul_scale = 1200 / 35;    // 35 = tamano original de la hitbox
// draw_sprite_ext(spr_alma, frame, soul_x, soul_y, soul_scale * spr_dir, soul_scale, 0, c_white, 1);
