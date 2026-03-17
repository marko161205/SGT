(define L_channel 10.0)
(define t_ox 0.085)
(define t_channel 0.020)
(define t_gate 0.1)
(define SC_overlap 210.0)


(define t_DrainElectrode 0.01)
(define t_Source 0.1)

(define L (+ 50.0 (+ L_channel (* 2.0 SC_overlap))))

(define Y_gate_top t_gate)
(define Y_ox_top (+ Y_gate_top t_ox))
(define Y_channel_top (+ Y_ox_top t_channel))
(define Y_source_top (+ Y_channel_top t_Source))
(define Y_drain_top (+ Y_source_top t_DrainElectrode))

(sdegeo:create-rectangle (position 0 0 0) (position L Y_gate_top 0) "Silicon" "Region_Gate")

(sdegeo:create-rectangle (position 0 Y_gate_top 0) (position L Y_ox_top 0) "SiO2" "Region_Insulator")

(sdegeo:create-rectangle (position 0 Y_ox_top 0) (position L Y_channel_top 0) "OxideAsSemiconductor" "Region_Channel")

(sdegeo:create-rectangle (position 0 Y_channel_top 0) (position (+ 25 SC_overlap) Y_source_top 0) "Platinum" "Region_Source")

(sdegeo:create-rectangle (position (- L (+ 25 SC_overlap)) Y_channel_top 0) (position L Y_source_top 0) "Titanium" "Region_Drain")

(sdegeo:create-rectangle (position (- L (+ 25 SC_overlap)) Y_source_top 0) (position L Y_drain_top 0) "Platinum" "Region_Drain_Electrode")




(sdedr:define-constant-profile "Profile_Gate_Doping" "BoronActiveConcentration" 1e20)
(sdedr:define-constant-profile-region "Place_Gate_Doping" "Profile_Gate_Doping" "Region_Gate")


(sdegeo:define-contact-set "gate" 4.0 (color:rgb 0 1 0) "##")
(sdegeo:define-2d-contact (find-edge-id (position (/ L 2.0) 0 0)) "gate")

(sdegeo:define-contact-set "source" 4.0 (color:rgb 1 0 0) "##")
(sdegeo:define-2d-contact (find-edge-id (position (/ (+ 25.0 SC_overlap) 2.0) Y_source_top 0)) "source")

(sdegeo:define-contact-set "drain" 4.0 (color:rgb 0 0 1) "##")
(sdegeo:define-2d-contact (find-edge-id (position (- L (/ (+ 25.0 SC_overlap) 2.0)) Y_drain_top 0)) "drain")





;; Global Mesh
(sdedr:define-refeval-window "RefEval_Global" "Rectangle" (position 0 0 0) (position L Y_drain_top 0))
(sdedr:define-refinement-size "RefSize_Global" 10.0 0.05 0.0 2.0 0.02 0.0)
(sdedr:define-refinement-placement "Place_Global" "RefSize_Global" "RefEval_Global")


;; Refinement 1: Accumulation Layer (IGZO / SiO2 Interface)
(sdedr:define-refeval-window "RefEval_Accum" "Rectangle" (position 0 (- Y_ox_top 0.005) 0) (position L (+ Y_ox_top 0.005) 0))
(sdedr:define-refinement-size "RefSize_Accum" 0.5 0.001 0.0 0.1 0.0005 0.0)
(sdedr:define-refinement-placement "Place_Accum" "RefSize_Accum" "RefEval_Accum")

;; Refinement 2: Mode I Injection Corner (Inner edge of Platinum Source meeting the IGZO)
(define Source_Inner_X (+ 25.0 SC_overlap))
(sdedr:define-refeval-window "RefEval_Schottky" "Rectangle" (position (- Source_Inner_X 1.0) Y_ox_top 0) (position (+ Source_Inner_X 1.0) Y_channel_top 0))
(sdedr:define-refinement-size "RefSize_Schottky" 0.05 0.001 0.0 0.01 0.0005 0.0)
(sdedr:define-refinement-placement "Place_Schottky" "RefSize_Schottky" "RefEval_Schottky")

(sdedr:define-refinement-size "RefSize_Channel" 2.0 0.002 0.0 0.5 0.001 0.0)

(sdedr:define-refinement-region "Place_Channel" "RefSize_Channel" "Region_Channel")


(sde:build-mesh "snmesh" "-a -c boxmethod" "sgt_msh")

