import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String? categoryName;
  final VoidCallback? callback;

  const CategoryCard({super.key,this.categoryName, this.callback});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: callback,
      child: Card(

        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin:  EdgeInsets.all(8),
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey,width: 2),
            gradient: LinearGradient(
              colors: [
                Colors.grey.shade600,
                Colors.grey.shade200,

                // Colors.deepPurple.shade400,
                // Colors.deepPurple.shade200,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Text(
            categoryName!,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
