# Description

This project sets up a database of times that can be interigated to generate delta times between events.  The Time() subroutine can be used to mark the events.  Then Delta_Time() can be used to get the delta time between any two events.  Two modes are avaialble depending on you machine and compile: System_Clock and CPU_Time.  Each have different characteristics depending on the machine and the compiler.  Milage may vary between these.

# Objects Created

Objects created
- Timing_Data

Public functions
- get_Units ( )
- Delta_Time ( TD2, TD1 )
   * TD2 - ikind: index into the times [1,N] for the later time
   * TD1 - ikind: index into the times [1,N] for the previous time
   * Result - rkind: The resultant delta time in Units

Public subroutines
- set_Mode ( Mode )
   * Mode - ikind: either System_Clock or CPU_Time from the Public data
- set_N ( N )
   * N - ikind: the number of saved times being used
- set_Units ( Units )
   * Units - ikind: either Seconds or Minutes from the Public data
- Time ( )

Public data
- System_Clock: use the System_Clock routines to keep time
- CPU_Time: use the CPU_Time routines to keep time
- Seconds: report delta time in seconds
- Minutes: report delta time in minutes

# Use

```fortran
Use kind_parameters_mod
Use timing_data_mod
!
Reak(KIND=rkind)     :: ans
Type ( Timing_Data ) :: TD
!
Call TD%set_Mode ( TD%System_Clock )
Call TD%set_Units ( TD%Seconds )
Call TD%set_N ( 2 )
!
Call TD%Time ( )
!
! Do somthing
!
Call TD%Time ( )
!
ans = TD%Delta_Time ( 2, 1 )
```

# Called Objects

- kind_parameters_mod

# Testing

No extra testing is needed.

# Left to do
- nothing
