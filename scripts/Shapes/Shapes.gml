function make_shape(_shape_type, _rotation_num, _shape_place) {
	switch _shape_type {

#region T shape
		case "T":
/*
	top ---> []
   left -> [][][] <- right
			 /\
	   controller cell
*/
			switch _shape_place {
				//left
				case 0:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
					}
				break;
				
				//right
				case 1:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
				
				//bottom
				case 2:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 1:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y
						break;
						
						case 2:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 3:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y
						break;
					}
				break;
			}
		break;
#endregion

#region I shape
		case "I":
/*
	top ---------> []
 middle ---------> []
controller cell -> []
bottom ----------> []

actual look: [][][][]
*/
			switch _shape_place {
				//bottom
				case 0:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
				
				//top
				case 1:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x + 64;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 64;
						break;
						
						case 2:
							x = obj_controllerCell.x + 64;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 64;
						break;
					}
				break;
				
				//middle
				case 2:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
					}
				break;
			}
		break;
#endregion

#region Square shape
		case "o":
/*
	top left -> [] [] <- top right
 bottom left -> [] [] <- controller cell
*/
			switch _shape_place {
				//top left
				case 0:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 1:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 3:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
				
				//top right
				case 1:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
				
				//bottom left
				case 2:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y
						break;
					}
				break;
			}
		break;
#endregion

#region L shape
		case "L":
/*
	top -> []
		   [] <- controller cell
 bottom -> [][] <- bottom right

actual look:	 []
			 [][][]
*/
			switch _shape_place {
				// bottom
				case 0:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
				
				// top
				case 1:
					switch _rotation_num {
						case 0:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
					}
				break;
				
				// bottom right
				case 2:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 1:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y + 32;
						break;
						
						case 3:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
			}
		break;

#endregion

#region J shape
		case "J":
/*
		   top -> []
				  [] <- controller cell
bottom right -> [][] <- bottom

actual look: []
			 [][][]
*/
			switch _shape_place {
				// bottom
				case 0:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
				
				// top
				case 1:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
					}
				break;
				
				// bottom left
				case 2:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y + 32;
						break;
						
						case 1:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 3:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
			}
		break;

#endregion

#region Z shape
		case "Z":
/*
left ----------> [][] <- controller cell
bottom ----------> [][] <- right
*/
			switch _shape_place {
				// left
				case 0:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
					}
				break;
				
				// bottom
				case 1:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 1:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 2:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 3:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
					}
				break;
				
				// right
				case 2:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y + 32;
						break;
						
						case 1:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 3:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
			}
		break;

#endregion

#region S shape
		case "S":
/*
controller cell -> [][] <- right
left ----------> [][] <- bottom
*/
			switch _shape_place {
				// right
				case 0:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
						
						case 1:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 2:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 3:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
					}
				break;
				
				// bottom
				case 1:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x;
							y = obj_controllerCell.y + 32;
						break;
						
						case 1:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y;
						break;
						
						case 2:
							x = obj_controllerCell.x;
							y = obj_controllerCell.y - 32;
						break;
						
						case 3:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y;
						break;
					}
				break;
				
				// bottom
				case 2:
					switch _rotation_num {
						case 0: 
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y + 32;
						break;
						
						case 1:
							x = obj_controllerCell.x - 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 2:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y - 32;
						break;
						
						case 3:
							x = obj_controllerCell.x + 32;
							y = obj_controllerCell.y + 32;
						break;
					}
				break;
			}
		break;

#endregion
	}
}