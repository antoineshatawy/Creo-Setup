!=====================================================================
!  config.pro  -  Creo Parametric (University / Student Edition)
!  Settings + mapkeys for faster day-to-day modeling
!
!  Lines starting with ! are comments.
!  Mapkeys are typed while the graphics window has focus
!  (e.g. type "ex" to start an Extrude).
!=====================================================================


!---------------------------------------------------------------------
!  UNITS & TEMPLATES  (metric, mm-N-s)
!  Swap to inlbs_* templates and unit_inch if you work in inches.
!---------------------------------------------------------------------
pro_unit_length                 unit_mm
pro_unit_mass                   unit_kilogram
template_solidpart              C:\Users\Public\Documents\Creo_Templates\start_part.prt
template_sheetmetalpart         $PRO_DIRECTORY\templates\mmns_part_sheetmetal_abs.prt
template_designasm              $PRO_DIRECTORY\templates\mmns_asm_design_abs.asm
drawing_setup_file              C:\Users\Public\Documents\Creo_Formats\iso_3rd_angle.dtl


!---------------------------------------------------------------------
!  STARTUP / FILES
!---------------------------------------------------------------------
! Blank browser = faster startup, no PTC home page
web_browser_homepage            about:blank
! File Open starts in the working directory
file_open_default_folder        working_directory
! Save in the working dir instead of wherever the file came from
save_object_in_current          yes
display_full_object_path        yes
prompt_on_exit                  yes
! Writes "~ Command" names to the trail file - handy for writing
! your own mapkeys (see notes at the bottom)
cmdmgr_trail_output             yes


!---------------------------------------------------------------------
!  DISPLAY
!---------------------------------------------------------------------
orientation                     isometric
! Keep datums visible but hide their tags (less clutter)
display_plane_tags              no
display_axis_tags               no
display_point_tags              no
display_coord_sys_tags          no


!---------------------------------------------------------------------
!  SKETCHER
!---------------------------------------------------------------------
! Look straight at the sketch plane when you enter Sketch
sketcher_starts_in_2d           yes
! Dims you type in stay locked/strong
sketcher_lock_modified_dims     yes
! Axes through extruded arcs (needed for coaxial holes/assembly)
show_axes_for_extr_arcs         yes


!---------------------------------------------------------------------
!  MODELING
!---------------------------------------------------------------------
allow_anatomic_features         yes


!=====================================================================
!  MAPKEYS live in mapkeys.pro (Creo 13+), not here:
!  %APPDATA%\PTC\ProENGINEER\Wildfire\.wf\.Settings\mapkeys.pro
!=====================================================================

! Hole charts: Creo defaults + HEATSET_* and PRINT_CLR_* (3D print)
hole_parameter_file_path        C:\Users\Public\Documents\Creo_Holes
! Flat-bottom holes by default (3D printing). Type 118 in the Hole dashboard for real drilled holes.
drilled_hole_tip_angle          180
! Drawing formats (A3/A4, 3rd angle)
pro_format_dir                  C:\Users\Public\Documents\Creo_Formats
