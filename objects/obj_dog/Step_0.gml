
// Initial scroll upwards when a dog appears | Deslizamiento hacia arriba inicial cuando aparece un perro
if dog_go_up == true {y-=2.5;}

// If the dog is jumping, gravity starts to affect him
// Si el perro esta saltando, inicia a afectarlo la gravedad
if dog_jumping
{
	vspeed += 0.65;
	
	if vspeed >= -2 {dog_rotate = true}
	
	image_angle += 0.5;
	
}

// Rotates for comedic effect
if dog_rotate == true
{
	image_angle += 9;
}


// Stops game from having infinite dogs loaded | Evita que el juego cargue infinitos perros
if y >= 1000 {instance_destroy()}