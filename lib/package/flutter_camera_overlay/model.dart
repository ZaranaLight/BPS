///ISO Card formats
///https://www.iso.org/standard/70483.html
enum OverlayFormat {
  ///Most banking cards and ID cards
  cardID1
}
enum OverlayOrientation { landscape, portrait }

abstract class OverlayModel {
  ///ratio between maximum allowable lengths of shortest and longest sides
  double? ratio;

  ///ratio between maximum allowable radius and maximum allowable length of shortest side
  double? cornerRadius;

  ///natural orientation for overlay
  OverlayOrientation? orientation;
}

class CardOverlay implements OverlayModel {
  CardOverlay(
      {this.ratio = 1.5,
      this.cornerRadius = 0.66,
      this.orientation = OverlayOrientation.landscape});

  @override
  double? ratio;
  @override
  double? cornerRadius;
  @override
  OverlayOrientation? orientation;

  static byFormat(OverlayFormat format) {
    switch (format) {
      case (OverlayFormat.cardID1):
          return CardOverlay(ratio: 1.79, cornerRadius: 0.064);
    }
  }
}
