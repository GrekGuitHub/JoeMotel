import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum ButtonType { primary, secondary, outlined, text }
enum ButtonSize { small, medium, large }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final ButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final Color? color;
  
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
    this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    final double height = switch (size) {
      ButtonSize.small => 40,
      ButtonSize.medium => 52,
      ButtonSize.large => 60,
    };
    
    final double fontSize = switch (size) {
      ButtonSize.small => 14,
      ButtonSize.medium => 16,
      ButtonSize.large => 18,
    };
    
    final double iconSize = switch (size) {
      ButtonSize.small => 18,
      ButtonSize.medium => 20,
      ButtonSize.large => 24,
    };
    
    final Widget button = switch (type) {
      ButtonType.primary => _buildPrimaryButton(height, fontSize, iconSize),
      ButtonType.secondary => _buildSecondaryButton(height, fontSize, iconSize),
      ButtonType.outlined => _buildOutlinedButton(height, fontSize, iconSize),
      ButtonType.text => _buildTextButton(height, fontSize, iconSize),
    };
    
    return isFullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
  
  Widget _buildPrimaryButton(double height, double fontSize, double iconSize) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: Size(0, height),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: _buildButtonContent(fontSize, iconSize, Colors.white),
    );
  }
  
  Widget _buildSecondaryButton(double height, double fontSize, double iconSize) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? AppColors.secondary,
        foregroundColor: Colors.white,
        minimumSize: Size(0, height),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: _buildButtonContent(fontSize, iconSize, Colors.white),
    );
  }
  
  Widget _buildOutlinedButton(double height, double fontSize, double iconSize) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: color ?? AppColors.primary,
        minimumSize: Size(0, height),
        side: BorderSide(
          color: color ?? AppColors.primary,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: _buildButtonContent(fontSize, iconSize, color ?? AppColors.primary),
    );
  }
  
  Widget _buildTextButton(double height, double fontSize, double iconSize) {
    return TextButton(
      onPressed: isLoading ? null : onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color ?? AppColors.primary,
        minimumSize: Size(0, height),
      ),
      child: _buildButtonContent(fontSize, iconSize, color ?? AppColors.primary),
    );
  }
  
  Widget _buildButtonContent(double fontSize, double iconSize, Color textColor) {
    if (isLoading) {
      return SizedBox(
        height: iconSize,
        width: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(textColor),
        ),
      );
    }
    
    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: iconSize),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    }
    
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}