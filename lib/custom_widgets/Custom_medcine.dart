import 'package:flutter/material.dart';
import 'Custom_medcine_data.dart';



class CustomMedcineItems extends StatelessWidget {
  const CustomMedcineItems({super.key});

  @override
  Widget build(BuildContext context) {
    return     Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) => CustomMedcine(CustomMedcineDataObject:AllCustomMedcineData[index]),
                separatorBuilder: (context, index) =>
              SizedBox(height: 7),
                itemCount: AllCustomMedcineData.length,
              ),
            );
  }
}

class CustomMedcine extends StatelessWidget {
  final CustomMedcineData CustomMedcineDataObject;
  const CustomMedcine({super.key, required this.CustomMedcineDataObject});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        color: Color(0xffFFFFFF),
      ),
      height: 90,
      width: 350,
      child: Padding(
        padding: EdgeInsets.only(left: 16.37, right: 17, top: 18.5, bottom: 15),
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
                  SizedBox(width:3),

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
    );
  }
}
