event_inherited()

// Variáveis de movimentação
hspd = 0
vspd = 0
dir = 0
walk_spd = 1
spd = walk_spd

// Sala da dungeon que a entidade está localizada
current_room = noone
current_x = x div global.ds_grid_width
current_y = y div global.ds_grid_height

// Estados
state = new State()
init_state(state)


actived = true