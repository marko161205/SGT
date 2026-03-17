Title ""

Controls {
}

IOControls {
	EnableSections
}

Definitions {
	Constant "Profile_Gate_Doping" {
		Species = "BoronActiveConcentration"
		Value = 1e+20
	}
	Refinement "RefSize_Global" {
		MaxElementSize = ( 10 0.05 0 )
		MinElementSize = ( 2 0.02 0 )
	}
	Refinement "RefSize_Accum" {
		MaxElementSize = ( 0.5 0.001 0 )
		MinElementSize = ( 0.1 0.0005 0 )
	}
	Refinement "RefSize_Schottky" {
		MaxElementSize = ( 0.05 0.001 0 )
		MinElementSize = ( 0.01 0.0005 0 )
	}
	Refinement "RefSize_Channel" {
		MaxElementSize = ( 2 0.002 0 )
		MinElementSize = ( 0.5 0.001 0 )
	}
}

Placements {
	Constant "Place_Gate_Doping" {
		Reference = "Profile_Gate_Doping"
		EvaluateWindow {
			Element = region ["Region_Gate"]
		}
	}
	Refinement "Place_Global" {
		Reference = "RefSize_Global"
		RefineWindow = Rectangle [(0 0) (480 0.315)]
	}
	Refinement "Place_Accum" {
		Reference = "RefSize_Accum"
		RefineWindow = Rectangle [(0 0.18) (480 0.19)]
	}
	Refinement "Place_Schottky" {
		Reference = "RefSize_Schottky"
		RefineWindow = Rectangle [(234 0.185) (236 0.205)]
	}
	Refinement "Place_Channel" {
		Reference = "RefSize_Channel"
		RefineWindow = region ["Region_Channel"]
	}
}

