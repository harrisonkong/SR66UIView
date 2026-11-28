# <img src="./docs/logo256.jpg" width="40" height="40" alt="skyRoute66 logo" style="vertical-align:middle"> SR66UIView

#### An enhanced UIView class for UIKit that provides automatic corner rounding based on view dimensions or a constant radius, adapting dynamically to layout changes and different screen sizes.

![Swift](https://img.shields.io/static/v1?label=Swift&message=6.0%20or%20above&color=%23FF4400&style=plastic)
![iOS](https://img.shields.io/static/v1?label=iOS&message=13.0%20or%20above&color=yellow&style=plastic)
![License](https://img.shields.io/static/v1?label=license&message=MIT&color=green&style=plastic)
![Category](https://img.shields.io/static/v1?label=category&message=User%20Interface&color=blue&style=plastic)

---

## VERSION HISTORY

| Version | Date | Description | Author |
| :--- | :--- | :--- | :--- |
| v1.0.0 | 2026-11-20 | Initial Swift Package Manager release | @harrisonkong |

## MINIMUM REQUIREMENTS

**Swift** 6.0 or above

**iOS** 13.0 or above

## DEPENDENCIES

- [SR66UIViewAutoCornerExtension](https://github.com/harrisonkong/SR66UIViewAutoCornerExtension) - 1.0.0 or above
- [SR66UIViewLengthCalculationBasis](https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis) - 1.0.0 or above

**Note:** **Swift Package Manager** will automatically resolve and install the required dependencies.

## WHAT IS IT?
`SR66UIView` enhances the functionality of `UIView` by providing these additional features:

### Dynamic Corner Radius
It uses the methods in [SR66UIViewAutoCornerExtension](https://github.com/harrisonkong/SR66UIViewAutoCornerExtension) as a base and allows you to dynamically calculate the corner radius based on one of the following:

- the width of the view
- the height of the view
- the length of the shorter edge of the view (width or height)
- the length of the longer edge of the view (width or height)
- a constant value

This is useful for views that change size (e.g. device rotation) or for catering to screen sizes of different devices (e.g., iPhone vs. iPad).

### Border Customization
It also lets users customize the border width, color and alpha value.

## INSTALLATION

### Swift Package Manager

In Xcode, select:

**File → Add Package Dependencies...**

Enter the Git repository URL:

```url
https://github.com/harrisonkong/SR66UIView
```

Add the `SR66UIView` package product to your application target.

Import the package in source files that use it:

```swift
import SR66UIView
```

## HOW TO USE IT

### Interface Builder

1. Drop a `UIView` in your view controller then change the class in the *Identity Inspector* pane to `SR66UIView` like this:

	<img src="./docs/Identity-Inspector.png" alt="identity inspector pane screenshot" width="380">

2. There will be 7 inspectable variables at the *Attribute Inspector* pane:

	<img src="./docs/Attribute-Inspector.png" alt="attribute inspector pane screenshot" width="380">
	
  - the 1st one **Auto Corner Rounding** is an on/off switch to control whether automatic corner radius calculation will be enabled.
  - the 2nd attribute **Corner Rounding Basis** is an integer that corresponds to the following:
	
	- 1 = width of the view
	
	- 2 = height of the view
	
	- 3 = shorter edge (width or height) of the view
	
	- 4 = longer edge (width or height) of the view
	
	- 5 = no calculation, set to a constant

		- If this is set to a negative number, it will be assumed to be 1.
		- If this is set to 0, it will default to 3.
		- If this is set to any number greater than 5, it will be assumed to be 5.

	  - the 3rd atrribute is **Corner Radius Constant** which is a CGFloat. This is only used if the previous attribute is 5 (constant).
	- the 4th attribute is **Corner Radius Factor** which is a CGFloat that is used to divide the chosen length in the 2nd attribute to calculate the corner radius. For example, if this is set to 24 and the previous attribute is 2 = height, the corner radius will be set to the height of the view divided by 24. Experiment to get the desired result. This attribute is not used if the 2nd attribute is set to 5 (constant).
	
  - The 5th, 6th and 7th attributes are **Border Color**, **Border Alpha**, and **Border Width**. Which are self explanatory.
	
	In this example, the view has a red border that is 5 points thick.

3. The immediate appearance of the view might differ from the one at runtime if the view size changes.

### Programmatically

Create an instance of the class and then set the attributes (see Interface Builder above for explanations of the attributes).

```swift
let myView = SR66UIView()

myView.autoCornerRounding = true
myView.cornerRoundingBasis = 2
myView.cornerRadiusConstant = 0.0  // not used here, only used if cornerRoundingBasis is 5
myView.cornerRadiusFactor = 24.0

myView.borderColor = UIColor.red
myView.borderAlpha = 1.0
myView.borderWidth = 5.0
```

The `cornerRoundingBasis` property accepts an integer corresponding to the `LengthCalculationBasis` enumeration provided by [SR66UIViewLengthCalculationBasis](https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis):

```swift
@objc public enum LengthCalculationBasis: Int {
    case width = 1
    case height
    case shorterEdge
    case longerEdge
    case constant
}
```

## KNOWN ISSUES

There are no known issues currently.

## LICENSE

`SR66UIView` is available under the [MIT License](LICENSE).