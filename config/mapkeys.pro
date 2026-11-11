mapkey s @MAPKEY_NAMESketch (s);@MAPKEY_LABELSketch;\
mapkey(continued) ~ Command `ProCmdDatumSketCurve` ;
mapkey e @MAPKEY_NAMEExtrude (e);@MAPKEY_LABELExtrude;\
mapkey(continued) ~ Command `ProCmdFtExtrude` ;
mapkey r @MAPKEY_NAMERevolve (r);@MAPKEY_LABELRevolve;\
mapkey(continued) ~ Command `ProCmdFtRevolve` ;
mapkey h @MAPKEY_NAMEHole (h);@MAPKEY_LABELHole;\
mapkey(continued) ~ Command `ProCmdHole` ;
mapkey c @MAPKEY_NAMEChamfer (c);@MAPKEY_LABELChamfer;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;
mapkey p @MAPKEY_NAMEPattern (p);@MAPKEY_LABELPattern;\
mapkey(continued) ~ Command `ProCmdPattern` ;
mapkey d @MAPKEY_NAMEDimension (in sketch) (d);@MAPKEY_LABELDimension (in sketch);\
mapkey(continued) ~ Command `ProCmdSketDimension` ;
mapkey a @MAPKEY_NAMEDatum Axis (a);@MAPKEY_LABELDatum Axis;\
mapkey(continued) ~ Command `ProCmdDatumAxis` ;
mapkey k @MAPKEY_NAMECoordinate System (k);@MAPKEY_LABELCoordinate System;\
mapkey(continued) ~ Command `ProCmdDatumCsys` ;
mapkey z @MAPKEY_NAMEZoom to Fit (z);@MAPKEY_LABELZoom to Fit;\
mapkey(continued) ~ Command `ProCmdViewRefit` ;
mapkey g @MAPKEY_NAMERegenerate (g);@MAPKEY_LABELRegenerate;\
mapkey(continued) ~ Command `ProCmdRegenPart` ;
mapkey mm @MAPKEY_NAMEMeasure (mm);@MAPKEY_LABELMeasure;\
mapkey(continued) ~ Command `ProCmdNmdTool` ;
mapkey $F5 @MAPKEY_NAMEToggle Planes ($F5);@MAPKEY_LABELToggle Planes;\
mapkey(continued) ~ Command `ProCmdEnvDtmDisp` ;
mapkey $F6 @MAPKEY_NAMEToggle Axes ($F6);@MAPKEY_LABELToggle Axes;\
mapkey(continued) ~ Command `ProCmdEnvAxisDisp` ;
mapkey $F7 @MAPKEY_NAMEToggle Points ($F7);@MAPKEY_LABELToggle Points;\
mapkey(continued) ~ Command `ProCmdEnvPntsDisp` ;
mapkey $F8 @MAPKEY_NAMEToggle Csys ($F8);@MAPKEY_LABELToggle Csys;\
mapkey(continued) ~ Command `ProCmdEnvCsysDisp` ;
mapkey ui @MAPKEY_NAMEUnits to Imperial IPS (ui);@MAPKEY_LABELUnits to Imperial IPS;\
mapkey(continued) ~ Command `ProCmdMmModelProperties` ;\
mapkey(continued) ~ Activate `mdlprops_dlg` `UNITS_lay_Controls.push_Change.lay_instance`;\
mapkey(continued) ~ Select `um_finder` `SystemsFinderList` 1 `sysunits5`;\
mapkey(continued) ~ Activate `um_finder` `PrincipalPush`;\
mapkey(continued) ~ Activate `um_sys_conv_new` `OKStd`;\
mapkey(continued) ~ Activate `um_finder` `ClosePush`;\
mapkey(continued) ~ Close `mdlprops_dlg` `mdlprops_dlg`;
mapkey um @MAPKEY_NAMEUnits to Metric mmNs (um);@MAPKEY_LABELUnits to Metric mmNs;\
mapkey(continued) ~ Command `ProCmdMmModelProperties` ;\
mapkey(continued) ~ Activate `mdlprops_dlg` `UNITS_lay_Controls.push_Change.lay_instance`;\
mapkey(continued) ~ Select `um_finder` `SystemsFinderList` 1 `sysunits3`;\
mapkey(continued) ~ Activate `um_finder` `PrincipalPush`;\
mapkey(continued) ~ Activate `um_sys_conv_new` `OKStd`;\
mapkey(continued) ~ Activate `um_finder` `ClosePush`;\
mapkey(continued) ~ Close `mdlprops_dlg` `mdlprops_dlg`;
mapkey 0 @MAPKEY_NAMEAll datums off (0);@MAPKEY_LABELAll datums off;\
mapkey(continued) ~ Command `ProCmdEnvDtmDisp` 0;\
mapkey(continued) ~ Command `ProCmdEnvAxisDisp` 0;\
mapkey(continued) ~ Command `ProCmdEnvPntsDisp` 0;\
mapkey(continued) ~ Command `ProCmdEnvCsysDisp` 0;
mapkey 9 @MAPKEY_NAMEAll datums on (9);@MAPKEY_LABELAll datums on;\
mapkey(continued) ~ Command `ProCmdEnvDtmDisp` 1;\
mapkey(continued) ~ Command `ProCmdEnvAxisDisp` 1;\
mapkey(continued) ~ Command `ProCmdEnvPntsDisp` 1;\
mapkey(continued) ~ Command `ProCmdEnvCsysDisp` 1;
mapkey 1 @MAPKEY_NAMEShaded with edges (1);@MAPKEY_LABELShaded with edges;\
mapkey(continued) ~ Command `ProCmdEnvShadedEdges`  1;
mapkey 2 @MAPKEY_NAMEShaded (2);@MAPKEY_LABELShaded;\
mapkey(continued) ~ Command `ProCmdEnvShaded`  1;
mapkey 3 @MAPKEY_NAMEHidden line (3);@MAPKEY_LABELHidden line;\
mapkey(continued) ~ Command `ProCmdEnvHidden`  1;
mapkey 4 @MAPKEY_NAMEWireframe (4);@MAPKEY_LABELWireframe;\
mapkey(continued) ~ Command `ProCmdEnvWireframe`  1;
mapkey vf @MAPKEY_NAMEView Front (vf);@MAPKEY_LABELView Front;\
mapkey(continued) ~ Command `ProCmdNamedViewsGalSelect`  `FRONT`;
mapkey vt @MAPKEY_NAMEView Top (vt);@MAPKEY_LABELView Top;\
mapkey(continued) ~ Command `ProCmdNamedViewsGalSelect`  `TOP`;
mapkey vr @MAPKEY_NAMEView Right (vr);@MAPKEY_LABELView Right;\
mapkey(continued) ~ Command `ProCmdNamedViewsGalSelect`  `RIGHT`;
mapkey vi @MAPKEY_NAMEView Isometric (vi);@MAPKEY_LABELView Isometric;\
mapkey(continued) ~ Command `ProCmdNamedViewsGalSelect`  `Default`;
mapkey vh @MAPKEY_NAMEHide selected (vh);@MAPKEY_LABELHide selected;\
mapkey(continued) ~ Command `ProCmdViewHide` ;
mapkey vu @MAPKEY_NAMEUnhide all (vu);@MAPKEY_LABELUnhide all;\
mapkey(continued) ~ Command `ProCmdViewShowAll` ;
mapkey vx @MAPKEY_NAMESection on FRONT (vx);@MAPKEY_LABELSection on FRONT;\
mapkey(continued) ~ Command `ProCmdXsecPlanar` ;\
mapkey(continued) ~ Select `main_dlg_cur` `PHTLeft.AssyTree` 1 `T3 2`;\
mapkey(continued) ~ Activate `main_dlg_cur` `dashInst0.Done`;
mapkey fs @MAPKEY_NAMEFilter Smart (fs);@MAPKEY_LABELFilter Smart;\
mapkey(continued) ~ Open `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Close `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Select `main_dlg_cur` `Sst_bar.filter_list` 1 `0`;
mapkey fg @MAPKEY_NAMEFilter Geometry (fg);@MAPKEY_LABELFilter Geometry;\
mapkey(continued) ~ Open `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Close `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Select `main_dlg_cur` `Sst_bar.filter_list` 1 `2`;
mapkey ff @MAPKEY_NAMEFilter Feature (ff);@MAPKEY_LABELFilter Feature;\
mapkey(continued) ~ Open `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Close `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Select `main_dlg_cur` `Sst_bar.filter_list` 1 `1`;
mapkey fd @MAPKEY_NAMEFilter Datums (fd);@MAPKEY_LABELFilter Datums;\
mapkey(continued) ~ Open `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Close `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Select `main_dlg_cur` `Sst_bar.filter_list` 1 `4`;
mapkey fq @MAPKEY_NAMEFilter Quilts (fq);@MAPKEY_LABELFilter Quilts;\
mapkey(continued) ~ Open `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Close `main_dlg_cur` `Sst_bar.filter_list`;\
mapkey(continued) ~ Select `main_dlg_cur` `Sst_bar.filter_list` 1 `3`;
mapkey xs @MAPKEY_NAMEExport STL and open in Orca (xs);@MAPKEY_LABELExport STL and open in Orca;\
mapkey(continued) ~ Command `ProCmdModelSaveAs` ;\
mapkey(continued) ~ Open `file_saveas` `type_option`;\
mapkey(continued) ~ Close `file_saveas` `type_option`;\
mapkey(continued) ~ Select `file_saveas` `type_option` 1 `db_549`;\
mapkey(continued) ~ Activate `file_saveas` `chk_customize_export` 1;\
mapkey(continued) ~ Activate `file_saveas` `OK`;\
mapkey(continued) ~ Update `export_slice` `ChordHeightPanel` `0.01`;\
mapkey(continued) ~ FocusOut `export_slice` `ChordHeightPanel`;\
mapkey(continued) ~ Update `export_slice` `AngleControlPanel` `0.1`;\
mapkey(continued) ~ FocusOut `export_slice` `AngleControlPanel`;\
mapkey(continued) ~ Activate `export_slice` `OK`;\
mapkey(continued) @SYSTEMpowershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File C:/Users/Public/Documents/open_latest_stl_in_orca.ps1;
mapkey xt @MAPKEY_NAMEExport STEP (xt);@MAPKEY_LABELExport STEP;\
mapkey(continued) ~ Command `ProCmdModelSaveAs` ;\
mapkey(continued) ~ Open `file_saveas` `type_option`;\
mapkey(continued) ~ Close `file_saveas` `type_option`;\
mapkey(continued) ~ Select `file_saveas` `type_option` 1 `db_539`;\
mapkey(continued) ~ Activate `file_saveas` `OK`;
mapkey xp @MAPKEY_NAMEExport PDF (drawing) (xp);@MAPKEY_LABELExport PDF (drawing);\
mapkey(continued) ~ Command `ProCmdModelSaveAs` ;\
mapkey(continued) ~ Open `file_saveas` `type_option`;\
mapkey(continued) ~ Close `file_saveas` `type_option`;\
mapkey(continued) ~ Select `file_saveas` `type_option` 1 `db_617`;\
mapkey(continued) ~ Activate `file_saveas` `OK`;\
mapkey(continued) ~ Activate `intf_profile` `pdf_export.pdf_launch_viewer` 0;\
mapkey(continued) ~ Activate `intf_profile` `OkPshBtn`;\
mapkey(continued) @SYSTEMpowershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File C:/Users/Public/Documents/move_latest_pdf.ps1;
mapkey xd @MAPKEY_NAMEExport DXF (drawing) (xd);@MAPKEY_LABELExport DXF (drawing);\
mapkey(continued) ~ Command `ProCmdModelSaveAs` ;\
mapkey(continued) ~ Open `file_saveas` `type_option`;\
mapkey(continued) ~ Close `file_saveas` `type_option`;\
mapkey(continued) ~ Select `file_saveas` `type_option` 1 `db_137`;\
mapkey(continued) ~ Activate `file_saveas` `OK`;\
mapkey(continued) ~ Activate `export_2d_dlg` `OK_Button`;
mapkey mp @MAPKEY_NAMEAssign PLA (mp);@MAPKEY_LABELAssign PLA;\
mapkey(continued) ~ Command `ProCmdMmModelProperties` ;\
mapkey(continued) ~ Activate `mdlprops_dlg` `MATERIAL_lay_Controls.push_Change.lay_instance`;\
mapkey(continued) ~ Activate `finder` `Current Dir`;\
mapkey(continued) ~ Select `finder` `FFileListPHLay.Filelist` 1 `pla.mtl`;\
mapkey(continued) ~ Activate `finder` `FFileListPHLay.Filelist` 1 `pla.mtl`;\
mapkey(continued) ~ Select `finder` `FModelList` 1 `PLA`;\
mapkey(continued) ~ RButtonArm `finder` `FModelList` `PLA`;\
mapkey(continued) ~ PopupOver `finder` `InModelPopup` 1 `FModelList`;\
mapkey(continued) ~ Open `finder` `InModelPopup`;\
mapkey(continued) ~ Close `finder` `InModelPopup`;\
mapkey(continued) ~ Activate `finder` `FAssignPushPopup`;\
mapkey(continued) ~ Activate `UI Message Dialog` `ok`;\
mapkey(continued) ~ Activate `finder` `FOkPush`;\
mapkey(continued) ~ Close `mdlprops_dlg` `mdlprops_dlg`;
mapkey mg @MAPKEY_NAMEAssign PETG (mg);@MAPKEY_LABELAssign PETG;\
mapkey(continued) ~ Command `ProCmdMmModelProperties` ;\
mapkey(continued) ~ Activate `mdlprops_dlg` `MATERIAL_lay_Controls.push_Change.lay_instance`;\
mapkey(continued) ~ Activate `finder` `Current Dir`;\
mapkey(continued) ~ Select `finder` `FFileListPHLay.Filelist` 1 `petg.mtl`;\
mapkey(continued) ~ Activate `finder` `FFileListPHLay.Filelist` 1 `petg.mtl`;\
mapkey(continued) ~ Select `finder` `FModelList` 1 `PETG`;\
mapkey(continued) ~ RButtonArm `finder` `FModelList` `PETG`;\
mapkey(continued) ~ PopupOver `finder` `InModelPopup` 1 `FModelList`;\
mapkey(continued) ~ Open `finder` `InModelPopup`;\
mapkey(continued) ~ Close `finder` `InModelPopup`;\
mapkey(continued) ~ Activate `finder` `FAssignPushPopup`;\
mapkey(continued) ~ Activate `UI Message Dialog` `ok`;\
mapkey(continued) ~ Activate `finder` `FOkPush`;\
mapkey(continued) ~ Close `mdlprops_dlg` `mdlprops_dlg`;
mapkey mw @MAPKEY_NAMEMass properties (mw);@MAPKEY_LABELMass properties;\
mapkey(continued) ~ Command `ProCmdNaModelProperties` ;\
mapkey(continued) ~ Activate `nma_model_massprop` `compute_btn`;
mapkey tk @MAPKEY_NAMEThickness check (tk);@MAPKEY_LABELThickness check;\
mapkey(continued) ~ Command `ProCmdNaGeometry3DThick` ;
mapkey ww @MAPKEY_NAMESave + erase not displayed + delete old versions (ww);@MAPKEY_LABELSave + erase not displayed + delete old versions;\
mapkey(continued) ~ Command `ProCmdModelSave` ;\
mapkey(continued) ~ Activate `file_saveas` `OK`;\
mapkey(continued) ~ Command `ProCmdModelEraseNotDisp` ;\
mapkey(continued) ~ Activate `file_erase_nd` `ok_pb`;\
mapkey(continued) ~ Command `ProCmdFilePurge` ;\
mapkey(continued) ~ Activate `0_std_confirm` `OK`;
mapkey of @MAPKEY_NAMEOpen working folder (of);@MAPKEY_LABELOpen working folder;\
mapkey(continued) @SYSTEMexplorer .;
mapkey jp @MAPKEY_NAMERound PLA 1.0 (jp);@MAPKEY_LABELRound PLA 1.0;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `1.0`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `1.0`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey jg @MAPKEY_NAMERound PETG 1.5 (jg);@MAPKEY_LABELRound PETG 1.5;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `1.5`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `1.5`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey jc @MAPKEY_NAMERound PETG-CF 2.0 (jc);@MAPKEY_LABELRound PETG-CF 2.0;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `2.0`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `2.0`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey jtp @MAPKEY_NAMETop round PLA 0.5 (jtp);@MAPKEY_LABELTop round PLA 0.5;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.5`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.5`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey jtg @MAPKEY_NAMETop round PETG 0.8 (jtg);@MAPKEY_LABELTop round PETG 0.8;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.8`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.8`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey jtc @MAPKEY_NAMETop round PETG-CF 1.0 (jtc);@MAPKEY_LABELTop round PETG-CF 1.0;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `1.0`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `1.0`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey up @MAPKEY_NAMEBed chamfer PLA 0.4 (up);@MAPKEY_LABELBed chamfer PLA 0.4;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.4`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.4`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey ug @MAPKEY_NAMEBed chamfer PETG 0.6 (ug);@MAPKEY_LABELBed chamfer PETG 0.6;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.6`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.6`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey uc @MAPKEY_NAMEBed chamfer PETG-CF 0.6 (uc);@MAPKEY_LABELBed chamfer PETG-CF 0.6;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.6`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.6`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey u4 @MAPKEY_NAMEOverhang chamfer 45 1.0 (u4);@MAPKEY_LABELOverhang chamfer 45 1.0;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `1.0`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `1.0`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey qp @MAPKEY_NAMERound PLA 0.04in (qp);@MAPKEY_LABELRound PLA 0.04in;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.04`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.04`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey qg @MAPKEY_NAMERound PETG 0.06in (qg);@MAPKEY_LABELRound PETG 0.06in;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.06`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.06`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey qc @MAPKEY_NAMERound PETG-CF 0.08in (qc);@MAPKEY_LABELRound PETG-CF 0.08in;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.08`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.08`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey qtp @MAPKEY_NAMETop round PLA 0.02in (qtp);@MAPKEY_LABELTop round PLA 0.02in;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.02`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.02`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey qtg @MAPKEY_NAMETop round PETG 0.03in (qtg);@MAPKEY_LABELTop round PETG 0.03in;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.03`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.03`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey qtc @MAPKEY_NAMETop round PETG-CF 0.04in (qtc);@MAPKEY_LABELTop round PETG-CF 0.04in;\
mapkey(continued) ~ Command `ProCmdRound` ;\
mapkey(continued) ~ FocusOut `round_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `round_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `round_setspg.0.0` `Rndch_Leg_MRU1` `0.04`;\
mapkey(continued) ~ Update `round_setspg.0.0` `Rndch_Leg_MRU1` `0.04`;\
mapkey(continued) ~ Activate `round_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey yp @MAPKEY_NAMEBed chamfer PLA 0.015in (yp);@MAPKEY_LABELBed chamfer PLA 0.015in;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.015`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.015`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey yg @MAPKEY_NAMEBed chamfer PETG 0.025in (yg);@MAPKEY_LABELBed chamfer PETG 0.025in;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.025`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.025`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey yc @MAPKEY_NAMEBed chamfer PETG-CF 0.025in (yc);@MAPKEY_LABELBed chamfer PETG-CF 0.025in;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.025`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.025`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey y4 @MAPKEY_NAMEOverhang chamfer 45 0.04in (y4);@MAPKEY_LABELOverhang chamfer 45 0.04in;\
mapkey(continued) ~ Command `ProCmdChamferEdge` ;\
mapkey(continued) ~ FocusOut `chamfer_setspg.0.0` `PH.rndchSets`;\
mapkey(continued) ~ Select `chamfer_setspg.0.0` `PH.DimTable` 2 `0` `R`;\
mapkey(continued) ~ Input `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.04`;\
mapkey(continued) ~ Update `chamfer_setspg.0.0` `Rndch_Leg_MRU1` `0.04`;\
mapkey(continued) ~ Activate `chamfer_setspg.0.0` `Rndch_Leg_MRU1`;
mapkey mc @MAPKEY_NAMEAssign PETG-CF (mc);@MAPKEY_LABELAssign PETG-CF;\
mapkey(continued) ~ Command `ProCmdMmModelProperties` ;\
mapkey(continued) ~ Activate `mdlprops_dlg` `MATERIAL_lay_Controls.push_Change.lay_instance`;\
mapkey(continued) ~ Activate `finder` `Current Dir`;\
mapkey(continued) ~ Select `finder` `FFileListPHLay.Filelist` 1 `petg-cf.mtl`;\
mapkey(continued) ~ Activate `finder` `FFileListPHLay.Filelist` 1 `petg-cf.mtl`;\
mapkey(continued) ~ Select `finder` `FModelList` 1 `PETG-CF`;\
mapkey(continued) ~ RButtonArm `finder` `FModelList` `PETG-CF`;\
mapkey(continued) ~ PopupOver `finder` `InModelPopup` 1 `FModelList`;\
mapkey(continued) ~ Open `finder` `InModelPopup`;\
mapkey(continued) ~ Close `finder` `InModelPopup`;\
mapkey(continued) ~ Activate `finder` `FAssignPushPopup`;\
mapkey(continued) ~ Activate `UI Message Dialog` `ok`;\
mapkey(continued) ~ Activate `finder` `FOkPush`;\
mapkey(continued) ~ Close `mdlprops_dlg` `mdlprops_dlg`;
mapkey $F12 @MAPKEY_NAMEMapkey cheat sheet (F12);@MAPKEY_LABELMapkey cheat sheet;\
mapkey(continued) @SYSTEMpowershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File C:/Users/Public/Documents/creo_cheatsheet.ps1;
mapkey $F11 @MAPKEY_NAME3D print fits table (F11);@MAPKEY_LABEL3D print fits;\
mapkey(continued) @SYSTEMpowershell -NoProfile -WindowStyle Hidden -Command Start-Process C:/Users/Public/Documents/print_fits.html;
