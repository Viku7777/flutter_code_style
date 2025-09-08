 // ignore_for_file: non_constant_identifier_names


import 'package:flutter_application_1/locator.dart';
import 'package:flutter_application_1/utils/style_sheet/colors.dart';
import 'package:flutter_application_1/utils/style_sheet/shapes.dart';

class StyleManager {
 

  // Colors Instance
  SFColors get COLORS => getlocators.get<SFColors>();

  // // Text Theme Instance
  // SFTextThemeCondensed get TEXT_CONDENSED => SFTextThemeCondensed();

  // // Text Theme Instance
  // SFTextThemeRubik get TEXT_Rubik => SFTextThemeRubik();

  // // Shape / Decoration Instance
  ShapeManager get SHAPES => getlocators.get<ShapeManager>();

  // // Icons Instance
  // SFIcons get ICONS => SFIcons();

  // // Images Instance
  // SFImages get IMAGES => SFImages();

  // // Config Instance
  // SFImages get CONFIGIMG => SFImages();

  // // Utility Instance
  // SFUtility get UTILS => SFUtility();

  // // Spacing Instance
  // SFSpacing get SPACING => SFSpacing();
}
