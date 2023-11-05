// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function draw_cell_shape(_shape, _x, _y, _image_index){
	switch _shape {

#region Draw T shape
		case "T":
			draw_sprite(spt_cell, _image_index, _x, _y+16); // bottom
			draw_sprite(spt_cell, _image_index, _x, _y-16); // top
			draw_sprite(spt_cell, _image_index, _x+32, _y+16); // left
			draw_sprite(spt_cell, _image_index, _x-32, _y+16); // right
		break;					  
#endregion						  
								  
#region Draw I shape			  
		case "I":				  
			draw_sprite(spt_cell, _image_index, _x+48, _y); // right
			draw_sprite(spt_cell, _image_index, _x-48, _y); // left
			draw_sprite(spt_cell, _image_index, _x+16, _y); // right middle
			draw_sprite(spt_cell, _image_index, _x-16, _y); // left middle
		break;					  
#endregion						  
								  
#region Draw square shape		  
		case "o":				  
			draw_sprite(spt_cell, _image_index, _x+16, _y-16); // top right
			draw_sprite(spt_cell, _image_index, _x-16, _y-16); // top left
			draw_sprite(spt_cell, _image_index, _x+16, _y+16); // bottom right
			draw_sprite(spt_cell, _image_index, _x-16, _y+16); // bottom left
		break;					  
#endregion						  
								  
#region Draw L shape			  
		case "L":				  
			draw_sprite(spt_cell, _image_index, _x+32, _y-16); // top right
			draw_sprite(spt_cell, _image_index, _x-0, _y+16); // top left
			draw_sprite(spt_cell, _image_index, _x+32, _y+16); // bottom right
			draw_sprite(spt_cell, _image_index, _x-32, _y+16); // bottom left
		break;
#endregion

#region Draw J shape
		case "J":
			draw_sprite(spt_cell, _image_index, _x-32, _y-16); // top right
			draw_sprite(spt_cell, _image_index, _x-0, _y+16); // top left
			draw_sprite(spt_cell, _image_index, _x+32, _y+16); // bottom right
			draw_sprite(spt_cell, _image_index, _x-32, _y+16); // bottom left
		break;					  
#endregion						  
								  
#region Draw Z shape			  
		case "Z":				  
			draw_sprite(spt_cell, _image_index, _x-32, _y-16); // top left
			draw_sprite(spt_cell, _image_index, _x, _y-16); // top center
			draw_sprite(spt_cell, _image_index, _x+32, _y+16); // bottom right
			draw_sprite(spt_cell, _image_index, _x, _y+16); // bottom center
		break;					  
#endregion						  
								  
#region Draw S shape			  
		case "S":				  
			draw_sprite(spt_cell, _image_index, _x+32, _y-16); // top right
			draw_sprite(spt_cell, _image_index, _x, _y-16); // top center
			draw_sprite(spt_cell, _image_index, _x-32, _y+16); // bottom left
			draw_sprite(spt_cell, _image_index, _x, _y+16); // bottom center
		break;
#endregion
	}
}