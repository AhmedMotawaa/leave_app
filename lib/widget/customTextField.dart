import 'package:flutter/material.dart';

class customTextField extends StatefulWidget {
  const customTextField({super.key});

  @override
  State<customTextField> createState() => _customTextFieldState();
}

class _customTextFieldState extends State<customTextField> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 40,
          width: 312,
          child: TextFormField(
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.person_2_outlined,
                color: Color(0xfff2E86AB),
              ),
              hint: Text(
                'Username/Email',
                style: TextStyle(
                  color: Color(0xfff2E86AB),

                  fontWeight: FontWeight.bold,
                ),
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              enabledBorder: OutlineInputBorder(
                // Border when the field is enabled
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Color(0xff2E86AB), width: 2),
              ),
            ),
          ),
        ),
        SizedBox(height: 13),
        Container(
          height: 40,
          width: 312,
          child: TextFormField(
            obscureText: _obscureText,
            decoration: InputDecoration(
              suffixIcon: GestureDetector(
                // Toggle password visibility
                onTap: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                child: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Color(0xfff2E86AB),
                ),
              ),

              prefixIcon: Icon(Icons.lock_outline, color: Color(0xfff2E86AB)),
              hint: Text(
                'Password',
                style: TextStyle(
                  color: Color(0xfff2E86AB),

                  fontWeight: FontWeight.bold,
                ),
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),

                //gapPadding: 20,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Color(0xff2E86AB), width: 2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
