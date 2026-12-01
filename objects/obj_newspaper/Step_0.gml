if (path_position >= 0.14 && path_position <= 0.33) {image_angle -=3 * rotatespeed}
if (path_position >= 0.36 && path_position <= 0.42) {image_angle -=1.4 * rotatespeed}
if (path_position >= 0.42 && path_position <= 0.49) {image_angle +=3 * rotatespeed}
if (path_position >= 0.49 && path_position <= 0.63) {image_angle -=1.5 * rotatespeed}
if (path_position >= 0.64 && path_position <= 0.75) {image_angle +=1.5 * rotatespeed}
if (path_position >= 0.8 && path_position <= 0.86) {image_angle -=1.5 * rotatespeed}


// Makes sure object is off screen to destroy | Se asegura que el objeto salga de pantalla para destruirlo
if path_position == 1 {hspeed = -3}
if x <= camera_get_view_x(view_camera[0]) - 30 {instance_destroy()}