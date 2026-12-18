
import 'package:flutter/material.dart';
import 'Custom_medcine_data.dart';

class CustomMedcineItems extends StatefulWidget {
  const CustomMedcineItems({super.key});

  @override
  State<CustomMedcineItems> createState() => _CustomMedcineItemsState();
}

class _CustomMedcineItemsState extends State<CustomMedcineItems> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) => CustomMedcine(
          CustomMedcineDataObject: AllCustomMedcineData[index],
          isSelected: selectedIndex == index,
          onTap: () {
            setState(() {
              selectedIndex = index;
            });
          },
        ),
        separatorBuilder: (context, index) => SizedBox(height: 7),
        itemCount: AllCustomMedcineData.length,
      ),
    );
  }
}

class CustomMedcine extends StatelessWidget {
  final CustomMedcineData CustomMedcineDataObject;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomMedcine({
    super.key,
    required this.CustomMedcineDataObject,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(17),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(17),
          color: isSelected
              ? Color(0xffFCE8EB)
              : Color(0xffFFFFFF),
        ),
        height: 90,
        width: 350,
        child: Padding(
          padding: EdgeInsets.only(
            left: 16.37,
            right: 17,
            top: 18.5,
            bottom: 15,
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    CustomMedcineDataObject.text,
                    style: TextStyle(
                      color: Color(0xff0E1A2B),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "Edit",
                    style: TextStyle(
                      color: Color(0xffA30D26),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 6),

              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: CustomMedcineDataObject.c1color,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 5,
                      ),
                      child: Center(
                        child: Text(
                          CustomMedcineDataObject.c1text,
                          style: TextStyle(
                            color: CustomMedcineDataObject.c1textcolor,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),

                  if (CustomMedcineDataObject.c2text != null) ...[
                    SizedBox(width: 3),

                    Container(
                      decoration: BoxDecoration(
                        color: CustomMedcineDataObject.c1color,
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        child: Center(
                          child: Text(
                            CustomMedcineDataObject.c2text!,
                            style: TextStyle(
                              color: CustomMedcineDataObject.c1textcolor,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
