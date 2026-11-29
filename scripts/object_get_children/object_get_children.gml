/**
@desc This function creates a list of all the children of an object
@param {Asset.GMObject} _parent The parent object
@param {Asset.GMObject|Array<Asset.GMObject>} [_excluded] Optional object or array of objects to exclude from list
@return {Array<Asset.GMObject>}
*/

function object_get_children(_parent, _excluded = [])
{
	// Turns a single excluded object into an array so it works with the rest of the code
	// Convierte a un objeto excluido solo en array para que funcione el resto del codigo
	var _child_list = [];
	var _exclude_list = is_array(_excluded) ? _excluded : [_excluded];
	

	// Creates temporary variable that is used to count trought the game's objects
	// Se crea variable temporal para contar los objetos en el juego
	var _obj = 0;
	while (object_exists(_obj))
	{
		// Checks if the object is a child of parent and not excluded 
		// Chequea si el objeto es child del parent elegido y no esta excluido
		if (object_is_ancestor(_obj, _parent) && !array_contains(_exclude_list, _obj))
		{
			array_push(_child_list, _obj);
		}
		_obj++;
	}
	// If no children are found, returns [_parent]
	// Si no se encuentran children, devuelve [_parent]
	if (array_length(_child_list) == 0 && !array_contains(_exclude_list, _parent))
	{
		array_push(_child_list, _parent);
	}
	return _child_list;
}