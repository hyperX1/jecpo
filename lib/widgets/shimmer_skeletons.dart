import 'package:jecpoapp/exports.dart';

Widget roundedSkeletonContainer({double height = 80.0, double width = 80.0}) {
  return Container(
    height: height,
    width: width,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
    ),
    child: const Skeleton(
      cornerRadius: 100,
    ),
  );
}

Widget textShimmer({double height = 5, double width = 30}) {
  return SizedBox(
    width: width,
    height: height,
    child: const Skeleton(),
  );
}

Widget orderDetailShimmer(){
  return Column(
    children: List.generate(6, (index)=> Padding(
      padding: const EdgeInsets.all(10),
      child: textShimmer(width: double.maxFinite,height: 15),
    )),
  );
}

Widget staticShimmer() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 30,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: 300),
      SizedBox(
        height: 30,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: 200),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
      SizedBox(
        height: 10,
      ),
      textShimmer(width: double.maxFinite),
    ],
  );
}

Widget profileShimmer() {
  return Row(
    children: [
      roundedSkeletonContainer(height: 50, width: 50),
      SizedBox(
        width: 10,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          textShimmer(width: 100, height: 20),
          SizedBox(
            height: 5,
          ),
          textShimmer(width: 150)
        ],
      )
    ],
  );
}

Widget faqsShimmer(){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        textShimmer(height: 30,width: 70),
        SizedBox(height: 10,),
        textShimmer(width: double.maxFinite,height: 10),
        SizedBox(height: 10,),
        textShimmer(width: 150,height: 10),
        SizedBox(height: 10,),
        boxShimmer(height: 40,width: double.maxFinite),
        SizedBox(height: 15,),
        boxShimmer(height: 40,width: double.maxFinite),
        SizedBox(height: 15,),
        boxShimmer(height: 40,width: double.maxFinite),
        SizedBox(height: 15,),
        boxShimmer(height: 40,width: double.maxFinite),
        SizedBox(height: 15,),
        boxShimmer(height: 40,width: double.maxFinite),
      ],
    ),
  );
}

Widget addressShimmer() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        boxShimmer(width: double.maxFinite),
        SizedBox(
          height: 10,
        ),
        boxShimmer(width: double.maxFinite),
      ],
    ),
  );
}

Widget courierShimmer() {
  final item = Row(
    children: [
      boxShimmer(width: 40, height: 40),
      SizedBox(
        width: 10,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          textShimmer(width: 70, height: 20),
          SizedBox(
            height: 10,
          ),
          textShimmer(width: 200, height: 20),
        ],
      ),
      Spacer(),
      SizedBox(
        width: 10,
      ),
      roundedSkeletonContainer(width: 30, height: 30),
    ],
  );
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        item,
        SizedBox(
          height: 15,
        ),
        item,
        SizedBox(
          height: 15,
        ),
        item,
        SizedBox(
          height: 15,
        ),
        item,
        SizedBox(
          height: 15,
        ),
      ],
    ),
  );
}

Widget boxShimmer({double height = 30.0, double width = 30.0}) {
  return SizedBox(
    height: height,
    width: width,
    child: const Skeleton(),
  );
}

Widget categoriesItemShimmer() {
  final item = Column(
    children: [
      boxShimmer(height: 50, width: 50),
      SizedBox(
        height: 5,
      ),
      textShimmer(width: 50)
    ],
  );
  return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(5, (index) => item));
}

Widget productGridShimmer() {
  return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          mainAxisExtent: 200),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            boxShimmer(width: double.maxFinite, height: 150),
            SizedBox(
              height: 10,
            ),
            textShimmer(width: 150),
            SizedBox(
              height: 5,
            ),
            textShimmer(width: 100),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                textShimmer(),
                SizedBox(
                  width: 5,
                ),
                textShimmer(),
                Spacer(),
                textShimmer()
              ],
            )
          ],
        );
      });
}

Widget disputeShimmer(){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        boxShimmer(width: double.maxFinite,height: 200),
        SizedBox(height: 10,),
        boxShimmer(width: double.maxFinite,height: 200),
        SizedBox(height: 10,),
        boxShimmer(width: double.maxFinite,height: 200),
      ],
    ),
  );
}

Widget productDetailShimmer() {
  return SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          boxShimmer(
            height: 200,
            width: double.maxFinite,
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              textShimmer(width: 200, height: 10),
              textShimmer(width: 70, height: 10),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              textShimmer(width: 130, height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  textShimmer(width: 50, height: 8),
                  SizedBox(
                    height: 10,
                  ),
                  textShimmer(width: 100, height: 8),
                ],
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          textShimmer(height: 5, width: double.maxFinite),
          SizedBox(
            height: 20,
          ),
          textShimmer(height: 5, width: double.maxFinite),
          SizedBox(
            height: 8,
          ),
          textShimmer(height: 5, width: 200),
          SizedBox(
            height: 20,
          ),
          textShimmer(height: 5, width: double.maxFinite),
          SizedBox(
            height: 8,
          ),
          textShimmer(height: 5, width: double.maxFinite),
          SizedBox(
            height: 8,
          ),
          textShimmer(height: 5, width: 300),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              textShimmer(height: 5, width: 100),
              textShimmer(height: 5, width: 100),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          textShimmer(height: 5, width: double.maxFinite),
          SizedBox(
            height: 20,
          ),
          textShimmer(height: 5, width: 200),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              boxShimmer(width: 50),
              SizedBox(
                width: 10,
              ),
              boxShimmer(width: 50),
              SizedBox(
                width: 10,
              ),
              boxShimmer(width: 50),
              SizedBox(
                width: 10,
              ),
              boxShimmer(width: 50),
              SizedBox(
                width: 10,
              ),
              boxShimmer(width: 50),
            ],
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  boxShimmer(),
                  SizedBox(
                    width: 10,
                  ),
                  textShimmer(height: 20, width: 10),
                  SizedBox(
                    width: 10,
                  ),
                  boxShimmer(),
                ],
              ),
              boxShimmer(width: 200)
            ],
          )
        ],
      ),
    ),
  );
}

Widget myCartShimmer() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        boxShimmer(height: 70, width: double.maxFinite),
        SizedBox(
          height: 10,
        ),
        boxShimmer(height: 70, width: double.maxFinite),
        SizedBox(
          height: 10,
        ),
        boxShimmer(height: 70, width: double.maxFinite),
        SizedBox(
          height: 20,
        ),
        boxShimmer(height: 50, width: double.maxFinite),
        SizedBox(
          height: 20,
        ),
        textShimmer(width: 100)
      ],
    ),
  );
}

Widget checkoutShimmer() {
  return SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          textShimmer(width: 100),
          SizedBox(
            height: 5,
          ),
          textShimmer(width: double.maxFinite),
          SizedBox(
            height: 10,
          ),
          boxShimmer(height: 50, width: double.maxFinite),
          SizedBox(
            height: 20,
          ),
          textShimmer(width: 70),
          SizedBox(
            height: 5,
          ),
          textShimmer(width: double.maxFinite),
          SizedBox(
            height: 10,
          ),
          boxShimmer(height: 100, width: double.maxFinite),
          SizedBox(
            height: 10,
          ),
          boxShimmer(height: 100, width: double.maxFinite),
          SizedBox(
            height: 10,
          ),
          Spacer(),
          textShimmer(width: 100),
          SizedBox(
            height: 10,
          ),
          boxShimmer(height: 60, width: double.maxFinite),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      textShimmer(width: 30),
                      SizedBox(
                        width: 10,
                      ),
                      textShimmer(height: 15, width: 50),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  textShimmer(width: 100),
                ],
              ),
              boxShimmer(height: 40, width: 100)
            ],
          )
        ],
      ),
    ),
  );
}

Widget paymentCardShimmer(){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        boxShimmer(
            width: double.maxFinite, height: 50),
        SizedBox(height: 10,),
        boxShimmer(
            width: double.maxFinite, height: 50),
        SizedBox(height: 10,),
        boxShimmer(
            width: double.maxFinite, height: 50),
        SizedBox(height: 10,),
        boxShimmer(
            width: double.maxFinite, height: 50),
        SizedBox(height: 10,),
        boxShimmer(
            width: double.maxFinite, height: 50),
        SizedBox(height: 10,),
      ],
    ),
  );
}
