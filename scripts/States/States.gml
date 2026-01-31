function State() constructor {
	start = function() {return}
	
	step = function() {return}
	
	stop = function() {return}
}


function run_state() {
	state.step()
}


function change_state(_new_state) {
	state.stop()
	state = _new_state
	state.start()
}


function init_state(_state) {
	state = _state
	state.start()
}