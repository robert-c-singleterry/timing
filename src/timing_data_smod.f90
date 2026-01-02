Submodule ( timing_data_mod ) timing_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Use_System_Clock
    Call System_Clock ( TD%C(TD%cnt), TD%CR(TD%cnt) )
  End Procedure Use_System_Clock
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Use_CPU_Time
    Call CPU_Time ( TD%T(TD%cnt) )
  End Procedure Use_CPU_Time
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure set_Mode
    TD%Mode_Set = .false.
    If ( Mode .eq. TD%System_Clock  .or.  Mode .eq. TD%CPU_Time ) Then
       TD%Mode     = Mode
       TD%Mode_Set = .true.
    Else
       Error Stop "Abort set_Mode: Mode is not System_Count or CPU_Time"
    End If
  End Procedure set_Mode
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure set_N
    TD%cnt   = 0
    TD%N     = N
    TD%N_Set = .true.
    If ( Allocated(TD%C) ) Deallocate ( TD%C, TD%CR, TD%T )
    Allocate ( TD%C(TD%N), TD%CR(TD%N), TD%T(TD%N) )
  End Procedure set_N
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure set_Units
    TD%Units_Set = .false.
    If ( Units .eq. TD%Seconds  .or.  Units .eq. TD%Minutes ) Then
       TD%Units     = Units
       TD%Units_Set = .true.
    Else
       Error Stop "Abort set_Units: Units is not Seconds or Minutes"
    End If
  End Procedure set_Units
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Units
       ans = TD%Units
  End Procedure get_Units
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Time
    TD%cnt = TD%cnt + 1_ikind
    If ( TD%Mode_Set ) Then
       If ( TD%N_Set  .and.  TD%cnt .le. TD%N ) Then
          If ( TD%Mode .eq. TD%System_Clock ) Then
             Call TD%Use_System_Clock ( )
          Else
             Call TD%Use_CPU_Time ( )
          End If
       Else
          Error Stop "Abort Time: Either N is not set or cnt > N"
       End If
    Else
       Error Stop "Abort Time: Mode is not set"
    End If
  End Procedure Time
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Delta_Time
    If ( TD%Units_Set ) Then
       If ( TD1 .gt. TD%N  .or.  TD2 .gt. TD%N ) Then
          Error Stop "Abort Delta_Time: TD1 or TD2 > N"
       Else
          If ( TD%Mode .eq. TD%System_Clock ) Then
             If ( TD%C(TD1) .gt. TD%C(TD2) ) Then
                DT = real ( TD%C(TD1) - TD%C(TD2) ) / real(TD%CR(TD1))
             Else
                DT = real ( TD%C(TD2) - TD%C(TD1) ) / real(TD%CR(TD1))
             End If
          Else
             If ( TD%T(TD1) .gt. TD%T(TD2) ) Then
                DT = TD%T(TD1) - TD%T(TD2)
             Else
                DT = TD%T(TD2) - TD%T(TD1)
             End If
          End If
       End If
       If ( TD%Units .eq. TD%Seconds ) Then
          Continue
       Else
          DT = DT / 60.0_rkind
       End If
    Else
       Error Stop "Abort Delta_Time: Units is not set"
    End If
  End Procedure Delta_Time
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule timing_data_smod
