/**
@desc This function creates a list of all the children of an object. "Unused" objects may not be called. Disable Remove unused assets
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
	
	// Reads a complete array of every object in the project
	// Lee todos los objetos del proyecto como un array
	var _obj = asset_get_ids(asset_object);
	
	// Creates temporary variable that is used to count trought the game's objects
	// Se crea variable temporal para contar los objetos en el juego
	for (var _i = 0; _i < array_length(_obj); _i++)
	{
		// Checks if the object is a child of parent and not excluded 
		// Chequea si el objeto es child del parent elegido y no esta excluido
		if (object_is_ancestor(_obj[_i], _parent) && !array_contains(_exclude_list, _obj[_i]))
		{
			array_push(_child_list, _obj[_i]);
		}
	}
	// If no children are found, returns [_parent]
	// Si no se encuentran children, devuelve [_parent]
	if (array_length(_child_list) == 0 && !array_contains(_exclude_list, _parent))
	{
		array_push(_child_list, _parent);
	}
	return _child_list;
}