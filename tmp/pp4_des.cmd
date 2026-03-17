File {
  * Pointing to your SDE mesh and custom parameter file
  Grid= "sgt_msh.tdr"
  Parameter= "IGZO.par"
  Current= "sgt_transfer.plt"
  Plot= "sgt_transfer.tdr"
}

Electrode {
  { Name="gate"   Voltage=0.0 WorkFunction=4.13 } 
  { Name="drain"  Voltage=0.0 WorkFunction=4.13 } 
  
  
  * Work function of Pt set to 4.6 eV as per Table I
  { Name="source" Voltage=0.0 Schottky WorkFunction=4.6 } 
}

Physics (Material="OxideAsSemiconductor") {
  Fermi
  Mobility( 
	ConstantMobility
	HighFieldSaturation
 )

  Traps(

    * 1. Acceptor tail states - exponential from conduction band
    ( Acceptor
      Exponential
      fromCondBand
      Conc      = 2.5e18
      EnergyMid = 0.0
      EnergySig = 0.013
      eXsection = 1e-15
      hXsection = 1e-15
    )

    * 2. Donor tail states - exponential from valence band
    ( Donor
      Exponential
      fromValBand
      Conc      = 3.0e20
      EnergyMid = 0.0
      EnergySig = 0.11
      eXsection = 1e-15
      hXsection = 1e-15
    )

    * 3. Acceptor Gaussian deep states near conduction band
    *    EnergyMid = 0.2 eV, measured from conduction band downward
    ( Acceptor
      Gaussian
      fromCondBand
      EnergyMid = 0.2
      EnergySig = 0.1
      Conc      = 1.0e16
      eXsection = 1e-15
      hXsection = 1e-15
    )

    * 4. Donor Gaussian deep states near valence band
    *    EnergyMid = 1.0 eV, measured from valence band upward
    ( Donor
      Gaussian
      fromValBand
      EnergyMid = 1.0
      EnergySig = 0.1
      Conc      = 1.0e17
      eXsection = 1e-15
      hXsection = 1e-15
    )

  )
}

Physics (Material="Silicon") {
  Fermi
  Mobility( ConstantMobility )
  EffectiveIntrinsicDensity( OldSlotboom )
}

Physics (Electrode = "source") {
  BarrierLowering
  
}

Physics (MaterialInterface = "Platinum/OxideAsSemiconductor") {
  Thermionic
}

Math {
  Extrapolate
  Derivatives
  RelErrControl
  Digits=5
  Notdamped=50
  Iterations=50
  TrapDLN(PeakSampling)=20
  RhsMin = 1e-20
}

Solve {
  * 1. Initial zero-bias equilibrium
  Coupled(Iterations=200) { Poisson }
  Coupled { Poisson Electron Hole }

        * Vg = 1V
  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="gate" Voltage=1.0 }
  ) { Coupled { Poisson Electron Hole } }

  * Sweep the Drain Voltage (0V to +30V)
  NewCurrentFile="IdVg_Vg_1_"
  Quasistationary (
    InitialStep=0.001 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="drain" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name = "drain" Voltage=0.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="gate" Voltage=5.0 }
  ) { Coupled { Poisson Electron Hole } }

  * Sweep the Drain Voltage (0V to +30V)
  NewCurrentFile="IdVg_Vg_5_"
  Quasistationary (
    InitialStep=0.001 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="drain" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name = "drain" Voltage=0.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="gate" Voltage=10.0 }
  ) { Coupled { Poisson Electron Hole } }

  * Sweep the Drain Voltage (0V to +30V)
  NewCurrentFile="IdVg_Vg_10_"
  Quasistationary (
    InitialStep=0.001 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="drain" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name = "drain" Voltage=0.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="gate" Voltage=15.0 }
  ) { Coupled { Poisson Electron Hole } }

  * Sweep the Drain Voltage (0V to +30V)
  NewCurrentFile="IdVg_Vg_15_"
  Quasistationary (
    InitialStep=0.001 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="drain" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name = "drain" Voltage=0.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="gate" Voltage=20.0 }
  ) { Coupled { Poisson Electron Hole } }

  * Sweep the Drain Voltage (0V to +30V)
  NewCurrentFile="IdVg_Vg_20_"
  Quasistationary (
    InitialStep=0.001 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="drain" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name = "drain" Voltage=0.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="gate" Voltage=25.0 }
  ) { Coupled { Poisson Electron Hole } }

  * Sweep the Drain Voltage (0V to +30V)
  NewCurrentFile="IdVg_Vg_25_"
  Quasistationary (
    InitialStep=0.001 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="drain" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name = "drain" Voltage=0.0 }
  ) { Coupled { Poisson Electron Hole } }

  Quasistationary (
    InitialStep=0.01 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="gate" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }

  * Sweep the Drain Voltage (0V to +30V)
  NewCurrentFile="IdVg_Vg_30_"
  Quasistationary (
    InitialStep=0.001 Increment=1.05 Decrement = 2
    MinStep=1e-6 MaxStep=0.05
    Goal { Name="drain" Voltage=30.0 }
  ) { Coupled { Poisson Electron Hole } }
}













