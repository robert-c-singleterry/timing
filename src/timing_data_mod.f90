Module timing_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Timing_Data
!
  Type Timing_Data
     Integer(KIND=ikind),  Public                             :: System_Clock=1, CPU_Time=2, Seconds=1, Minutes=2
     Integer(KIND=ikind),  Private                            :: cnt, N, Mode, Units
     Integer(KIND=sikind), Private, Allocatable, Dimension(:) :: C, CR
     Real(KIND=rkind),     Private, Allocatable, Dimension(:) :: T
     Logical,              Private                            :: Mode_Set, Units_Set, N_Set
  Contains
    Procedure, Private :: Use_System_Clock, Use_CPU_Time
    Procedure, Public  :: set_Mode, set_N, set_Units
    Procedure, Public  :: get_Units
    Procedure, Public  :: Time, Delta_Time
  End Type Timing_Data
!
  Interface
!
     Module Subroutine Use_System_Clock ( TD )
       Implicit None
       Class ( Timing_Data ), Intent(inout) :: TD
     End Subroutine Use_System_Clock
!
     Module Subroutine Use_CPU_Time ( TD )
       Implicit None
       Class ( Timing_Data ), Intent(inout) :: TD
     End Subroutine Use_CPU_Time
!
     Module Subroutine set_Mode ( TD, Mode )
       Implicit None
       Class ( Timing_Data ), Intent(inout) :: TD
       Integer(KIND=ikind),   Intent(in)    :: Mode
     End Subroutine set_Mode
!
     Module Subroutine set_N ( TD, N )
       Implicit None
       Class ( Timing_Data ), Intent(inout) :: TD
       Integer(KIND=ikind),   Intent(in)    :: N
     End Subroutine set_N
!
     Module Subroutine set_Units ( TD, Units )
       Implicit None
       Class ( Timing_Data ), Intent(inout) :: TD
       Integer(KIND=ikind),   Intent(in)    :: Units
     End Subroutine set_Units
!
     Module Function get_Units ( TD ) Result ( ans )
       Implicit None
       Class ( Timing_Data ), Intent(in) :: TD
       Integer                            :: ans
     End Function get_Units
!
     Module Subroutine Time ( TD )
       Implicit None
       Class ( Timing_Data ), Intent(inout) :: TD
     End Subroutine Time
!
     Module Function Delta_Time ( TD, TD2, TD1 ) Result ( DT )
       Implicit None
       Class ( Timing_Data ), Intent(inout) :: TD
       Integer(KIND=ikind),   Intent(in)    :: TD2, TD1
       Real(KIND=rkind)                     :: DT
     End Function Delta_Time
!
  End Interface
!
End Module timing_data_mod
