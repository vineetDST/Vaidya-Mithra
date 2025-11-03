import 'package:flutter/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/MyWidgets/MyCheckBox.dart';
import 'package:ysr_mithra/ProcedureSearch/add_filters.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Get_Branch_Details.dart';
import 'package:ysr_mithra/models/Procedure_categorylist.dart';
import 'package:ysr_mithra/models/Procedure_subcategorylist.dart';
import 'package:ysr_mithra/models/disfeedlistnew.dart';
import 'package:ysr_mithra/models/getcasefinallist.dart';
import 'package:ysr_mithra/models/occupationofpatientreferralmain.dart';
import 'package:ysr_mithra/models/procedurelist.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/services/save_filter_data.dart';
import 'package:ysr_mithra/testing/procedure_search_screen.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

class ProcedureSearchScreen extends StatefulWidget {


  ProcedureSearchScreen({Key? key, }) : super(key: key);


  @override
  _ProcedureSearchScreenState createState() => _ProcedureSearchScreenState();
}

class _ProcedureSearchScreenState extends State<ProcedureSearchScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController CaseNumberEditTextController = TextEditingController();
  List<GetCaseFinalList> displaycasefinallistmain = [];
   
  GetCaseFinalList discasedisplayfinallist = new GetCaseFinalList();
  AddFilterDetailsAlert customalert = new AddFilterDetailsAlert();
  ExceptionHandle excep = ExceptionHandle();


  List<ProcedurecategoryList> proccategorylistmain = [];

  List SchemeTypeList = [
    "Aarogyasri",
    "Aarogya Raksha",
    "Employee Health Scheme"
  ];
  String? myschemetype;
  String? myselectedschemetypesend ;
  ProgressDialog? progressDialog;
  TextEditingController searchEditTextController = TextEditingController() ;

  bool isExpand=false;

  List<ProcedureList> getprocedurelist = [];
  List<ProcedureList> displayfinallistmainaftersearch = [];
  List<ProceduresubcategoryList> procsubcategorylistMain = [];
  ProceduresubcategoryList proceduresubcategory =  new ProceduresubcategoryList();
  // Not Used
  ProcedureList displayfinallist = new ProcedureList();


  StateSetter? _setState;

  int loadmoreval = 0;




  String? ErrorMessage;
  List FamilyTypeList = ["Category", "Sub - Category"];
  String? categoryselectedvalue;
  String? subcategoryselectedvalue   ;

  bool ipboolval = false;
  bool shorttermboolval = false;
  bool daycareboolval = false;
  int _1questionvalue = -1;
  String _1questionvaluesend = "";
  ProcedurecategoryList? procedurecategory;

  String sendcheckboxval = "";






  @override
  void initState() {

    /*  setState(() {
      isExpand=false;
    });*/


    // getSharedPrefs();



/*

    final _multiplefilter = Provider.of<MultipleNotifierForFiltering>(context);

    String category = _multiplefilter.selectedcategory;
    print(category);

*/

    super.initState();

  }





/*

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final _multiplefilter = Provider.of<MultipleNotifierForFiltering>(context);

    String category = _multiplefilter.selectedcategory;
    print(category);
  }


*/


  Future getSharedPrefs() async {
    DoAPICall();
    ProcedureCateList();

    /* final _multiplefilter = Provider.of<MultipleNotifierForFiltering>(context);

    String category = _multiplefilter.selectedcategory;
    print(category);*/

  }


  void filterSearchResults(String query) {
    displayfinallistmainaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < getprocedurelist.length; i++) {
        displayfinallist = getprocedurelist[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if ((displayfinallist.procedureName ?? '').toLowerCase().contains(query.toLowerCase())   ) {
          setState(() {
            displayfinallistmainaftersearch.add(getprocedurelist[i]);
            int i1 = displayfinallistmainaftersearch.length;
            int i2 = displayfinallistmainaftersearch.length;
          });
        }
      }
    } else {
      for (int i = 0; i < getprocedurelist.length; i++) {
        setState(() {
          displayfinallistmainaftersearch.add(getprocedurelist[i]);
        });
      }
    }
  }
















  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog = ProgressDialog(context: context, barrierDismissible: false);







    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Procedure Search"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: ListView(
        children: <Widget>[



          Row(children: [
            Expanded(
              flex: 5,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.060,
                margin: EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.020,
                    right: MediaQuery.of(context).size.height * 0.017,
                    top: MediaQuery.of(context).size.height * 0.010,
                    bottom: MediaQuery.of(context).size.height * 0.010),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(spreadRadius: 1),
                  ],
                ),
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.010,
                    right: MediaQuery.of(context).size.height * 0.010,
                    top: MediaQuery.of(context).size.height * 0.010,
                    bottom: MediaQuery.of(context).size.height * 0.010),
                // color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: ButtonTheme(
                          alignedDropdown: true,
                          child: DropdownButton<String>(
                            isExpanded: true,
                            value: myschemetype,
                            iconSize: 30,
                            icon: (null),
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                            hint: Text('Select Scheme'),
                            onChanged: (String? newValue) {
                              setState(() {
                                displaycasefinallistmain.clear();
                                displayfinallistmainaftersearch.clear();

                                myschemetype = newValue;

                                // DoAPICall();
                                DoAPICallwithFilters();
                                ProcedureCateList();



                                subcategoryselectedvalue = null;
                                procsubcategorylistMain.clear();
                                _1questionvalue = -1;
                                ipboolval = false;
                                shorttermboolval = false;
                                daycareboolval = false;




                                if(newValue == "Aarogyasri"){
                                  myselectedschemetypesend ==  "asri" ;
                                } else if (newValue == "Aarogya Raksha"){
                                  myselectedschemetypesend ==  "aarogya" ;
                                } else {
                                  myselectedschemetypesend ==  "ehs" ;
                                }



                                // print(myschemetype);
                              });
                            },
                            items: SchemeTypeList?.map((item) {
                              return new DropdownMenuItem(
                                child: new Text(
                                  item,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                value: item.toString(),
                              );
                            })?.toList() ??
                                [],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                margin: EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.005,
                    right: MediaQuery.of(context).size.height * 0.025,
                    top: MediaQuery.of(context).size.height * 0.0,
                    bottom: MediaQuery.of(context).size.height * 0.020),
                /* padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.005,
                      right: MediaQuery.of(context).size.height * 0.025,
                      top: MediaQuery.of(context).size.height * 0.020,
                      bottom: MediaQuery.of(context).size.height * 0.020),*/
                child:
                // Icon(Icons.filter_alt_sharp),











               IconButton(
                    icon: Icon(Icons.filter_alt,

                      size: MediaQuery.of(context).size.height * 0.060, color: Colors.lightGreen[900],),
                   onPressed: () async {






                    /* Navigator.of(context).push(
                       MaterialPageRoute(
                         builder: (BuildContext context) {
                           return ProcedureSearchScreenTest();
                         },
                       ),*/





                 /*  if(myselectedschemetypesend == null){
                     print(myschemetype);
                     final snackBar = SnackBar(content: Text("Please Select Scheme to get Categories"), backgroundColor: Colors.deepOrange);
                     ScaffoldMessenger.of(context).showSnackBar(snackBar);
                   }
                   else {
                     customalert.showBeneficiary(context, proccategorylistmain, myselectedschemetypesend);
                   }*/











                     if(myschemetype == null){

                       final snackBar = SnackBar(content: Text("Please Select Scheme to get Categories"), backgroundColor: Colors.deepOrange);
                       ScaffoldMessenger.of(context).showSnackBar(snackBar);
                     } else {
                       showDialog(
                         // barrierDismissible: false,
                           context: context,
                           builder: (BuildContext context)
                           {
                             return StatefulBuilder(
                                 builder: (context, setState) {

                                   _setState = setState;

                                  /* procedurecategory = new ProcedurecategoryList();
                                   proceduresubcategory = new ProceduresubcategoryList();
                                   progressDialog = ProgressDialog(context: context, barrierDismissible: false);*/

                                   ConnectivityService connectivityservice = new ConnectivityService();
                                   APIService apiService = new APIService();
                                   ExceptionHandle excep ;


                                   void _handle1questionchanges(int? value) {
                                     setState(() {
                                       _1questionvalue = value ?? -1;

                                       switch (_1questionvalue) {
                                         case 5:
                                           _1questionvaluesend = "Y";
/*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/
                                           break;
                                         case 0:
                                           _1questionvaluesend = "N";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
                                           break;
                                       }
                                     });
                                   }













                                   return
                                     Dialog(
                                       // backgroundColor : Colors.black12,
                                       insetPadding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.010),
                                       child:

                                       Scrollbar(
                                         child:
                                         SingleChildScrollView(
                                           // physics: ScrollPhysics(),
                                           physics: const PageScrollPhysics(parent: ClampingScrollPhysics()),
                                           child:

                                           Container(
                                             // height:MediaQuery.of(context).size.height * 0.090 ,
                                             width: double.infinity,
                                             alignment: Alignment.center,
                                             margin: EdgeInsets.only(
                                               left: MediaQuery.of(context).size.height * 0.0,
                                               top: MediaQuery.of(context).size.height * 0.00,
                                               bottom: MediaQuery.of(context).size.height * 0.00,
                                               right: MediaQuery.of(context).size.height * 0.0,
                                             ),
                                             padding: EdgeInsets.all(MediaQuery
                                                 .of(context)
                                                 .size
                                                 .height * 0.0),
                                             decoration: BoxDecoration(
                                               borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.005),
                                               color: Colors.white,
                                             ),
                                             child:

                                             Column(
                                               // mainAxisSize: MainAxisSize.min,
                                               children: <Widget>[
                                                 // SizedBox(height: 10.0),

                                                 Icon(
                                                   Icons.filter_alt,
                                                   color: Colors.green,
                                                   size: MediaQuery
                                                       .of(context)
                                                       .size
                                                       .height * 0.065,
                                                 ),
                                                 // const SizedBox(height: 5.0),
                                                 Text(
                                                   "Filters",
                                                   style: TextStyle(
                                                       fontSize: MediaQuery
                                                           .of(context)
                                                           .size
                                                           .height * 0.030,
                                                       color: Colors.black,
                                                       fontWeight: FontWeight.bold),
                                                   textAlign: TextAlign.center,
                                                 ),
                                                 Divider(
                                                   color: Colors.blue,
                                                   height: MediaQuery
                                                       .of(context)
                                                       .size
                                                       .height * 0.007,
                                                 ),

                                                 Container(
                                                   margin: EdgeInsets.all(MediaQuery.of(context).size.height * 0.00),
                                                   child:
                                                   Card(
                                                     elevation: MediaQuery
                                                         .of(context)
                                                         .size
                                                         .height * 0.00,
                                                     margin: EdgeInsets.all(MediaQuery
                                                         .of(context)
                                                         .size
                                                         .height * 0.00),
                                                     color: Colors.white,
                                                     // color: Colors.green[500],
                                                     // color: Colors.blueGrey[50],
                                                     // color:    [Colors.green[400], Colors.green[300]],
                                                     child:
                                                     Container(
                                                       padding: EdgeInsets.only(
                                                           left: MediaQuery
                                                               .of(context)
                                                               .size
                                                               .height * 0.003,
                                                           right: MediaQuery
                                                               .of(context)
                                                               .size
                                                               .height * 0.003,
                                                           bottom: MediaQuery
                                                               .of(context)
                                                               .size
                                                               .height * 0.003,
                                                           top: MediaQuery
                                                               .of(context)
                                                               .size
                                                               .height * 0.025),
                                                       child: Column(
                                                           crossAxisAlignment: CrossAxisAlignment.start,
                                                           children: <Widget>[


                                                             Container(
                                                               padding: EdgeInsets.only(
                                                                   left: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   right: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   top: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   bottom: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.0),
                                                               width: double.infinity,
                                                               // height: SizeConfig.blockSizeVertical * 15,
                                                               /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                                               child: Column(
                                                                   crossAxisAlignment: CrossAxisAlignment
                                                                       .start,
                                                                   children: <Widget>[
                                                                     Container(
                                                                       padding: EdgeInsets.only(
                                                                           left: MediaQuery
                                                                               .of(context)
                                                                               .size
                                                                               .height * 0.00,
                                                                           right: 0,
                                                                           top: MediaQuery
                                                                               .of(context)
                                                                               .size
                                                                               .height * 0.0,
                                                                           bottom: MediaQuery
                                                                               .of(context)
                                                                               .size
                                                                               .height * 0.005),
                                                                       child: Row(
                                                                           mainAxisSize: MainAxisSize.max,
                                                                           mainAxisAlignment: MainAxisAlignment
                                                                               .start,
                                                                           crossAxisAlignment: CrossAxisAlignment
                                                                               .center,
                                                                           children: <Widget>[


                                                                             Expanded(
                                                                               child:
                                                                               Column(
                                                                                   mainAxisAlignment: MainAxisAlignment
                                                                                       .start,
                                                                                   crossAxisAlignment: CrossAxisAlignment
                                                                                       .start,
                                                                                   children: <Widget>[

                                                                                     Container(
                                                                                       padding: EdgeInsets
                                                                                           .only(
                                                                                           left: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.025,
                                                                                           right: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.025,
                                                                                           top: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.005,
                                                                                           bottom: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.010),
                                                                                       height: MediaQuery
                                                                                           .of(context)
                                                                                           .size
                                                                                           .height * 0.080,
                                                                                       child: Container(
                                                                                         decoration: BoxDecoration(
                                                                                           borderRadius: BorderRadius
                                                                                               .circular(
                                                                                               MediaQuery
                                                                                                   .of(
                                                                                                   context)
                                                                                                   .size
                                                                                                   .height *
                                                                                                   0.012),
                                                                                           color: Colors
                                                                                               .white,
                                                                                           boxShadow: [
                                                                                             BoxShadow(
                                                                                                 spreadRadius: 1),
                                                                                           ],
                                                                                         ),
                                                                                         padding: EdgeInsets
                                                                                             .only(
                                                                                             left: MediaQuery
                                                                                                 .of(context)
                                                                                                 .size
                                                                                                 .height *
                                                                                                 0.005,
                                                                                             right: MediaQuery
                                                                                                 .of(context)
                                                                                                 .size
                                                                                                 .height *
                                                                                                 0.015,
                                                                                             top: MediaQuery
                                                                                                 .of(context)
                                                                                                 .size
                                                                                                 .height *
                                                                                                 0.00),
                                                                                         // color: Colors.white,
                                                                                         child: Row(
                                                                                           mainAxisAlignment:
                                                                                           MainAxisAlignment
                                                                                               .spaceBetween,
                                                                                           children: <
                                                                                               Widget>[
                                                                                             Expanded(
                                                                                               child: DropdownButtonHideUnderline(
                                                                                                 child: ButtonTheme(
                                                                                                   alignedDropdown: true,
                                                                                                   child: DropdownButton<
                                                                                                       String>(
                                                                                                     isExpanded: true,
                                                                                                     value: categoryselectedvalue,
                                                                                                     iconSize: MediaQuery
                                                                                                         .of(
                                                                                                         context)
                                                                                                         .size
                                                                                                         .height *
                                                                                                         0.040,
                                                                                                     // icon: (null),
                                                                                                     style: TextStyle(
                                                                                                       color: Colors
                                                                                                           .black54,
                                                                                                       fontSize: MediaQuery
                                                                                                           .of(
                                                                                                           context)
                                                                                                           .size
                                                                                                           .height *
                                                                                                           0.022,
                                                                                                     ),
                                                                                                     hint: Text(
                                                                                                       'Category',
                                                                                                       overflow: TextOverflow
                                                                                                           .ellipsis,),
                                                                                                     onChanged: (
                                                                                                         String? newValue) {
                                                                                                       setState(() {

                                                                                                         categoryselectedvalue = newValue;
                                                                                                         procsubcategorylistMain.clear();


                                                                                                         subcategoryselectedvalue = null;

                                                                                                          GetSubCategory(categoryselectedvalue ?? '');

                                                                                                         progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");


/*



                                                                                                         connectivityservice.checkconnectivity().then((intenet) async {
                                                                                                           if (intenet != null && intenet) {
                                                                                                             if (myschemetype == null || myschemetype == "Aarogyasri") {


                                                                                                               var user = await apiService.ProcedureSubCategoryList("asri", subcategoryselectedvalue);


                                                                                                               try {
                                                                                                                 if (user.getproceduresubcategorylist.isEmpty) {
                                                                                                                   setState(() {
                                                                                                                     procsubcategorylistMain = user.getproceduresubcategorylist;
                                                                                                                   });
                                                                                                                   progressDialog?.dismiss();

                                                                                                                   Fluttertoast.showToast(
                                                                                                                       msg: 'Data Found', toastLength: Toast.LENGTH_LONG);


                                                                                                                 }
                                                                                                               } catch (_) {
                                                                                                                 excep = user;
                                                                                                                 String errormessage = excep.message;
                                                                                                                 if (errormessage.isNotEmpty) {
                                                                                                                   progressDialog?.dismiss();

                                                                                                                   Fluttertoast.showToast(
                                                                                                                       msg: errormessage, toastLength: Toast.LENGTH_LONG);


                                                                                                                 }
                                                                                                               }

                                                                                                               setState(() {
                                                                                                                 procsubcategorylistMain = user.getproceduresubcategorylist;
                                                                                                                 print(procsubcategorylistMain);

                                                                                                               });



                                                                                                               progressDialog?.dismiss();





                                                                                                             }
                                                                                                           }else {
                                                                                                             progressDialog?.dismiss();

                                                                                                             Fluttertoast.showToast(msg: 'No Internet Connectivity', toastLength: Toast.LENGTH_LONG);

                                                                                                           }
                                                                                                         });


*/












                                                                                                       });
                                                                                                     },
                                                                                                     items: proccategorylistmain
                                                                                                         ?.map((procedurecategory) {
                                                                                                       String slocname =
                                                                                                           procedurecategory.id ?? '' ;
                                                                                                       // print(slocname);
                                                                                                       return new DropdownMenuItem(
                                                                                                         child: new Text(
                                                                                                           procedurecategory.name !=
                                                                                                               null
                                                                                                               ? "${procedurecategory.name}"
                                                                                                               : "Category Name",
                                                                                                           overflow:
                                                                                                           TextOverflow
                                                                                                               .ellipsis,
                                                                                                         ),
                                                                                                         value: procedurecategory
                                                                                                             .id
                                                                                                             .toString(),
                                                                                                       );
                                                                                                     })?.toList() ??
                                                                                                         [],
                                                                                                   ),
                                                                                                 ),
                                                                                               ),
                                                                                             ),
                                                                                           ],
                                                                                         ),
                                                                                       ),
                                                                                     ),
                                                                                   ]
                                                                               ),
                                                                             ),

                                                                           ]),
                                                                     ),
                                                                   ]),
                                                             ),


                                                             Container(
                                                               padding: EdgeInsets.only(
                                                                   left: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   right: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   top: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   bottom: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.0),
                                                               width: double.infinity,
                                                               // height: SizeConfig.blockSizeVertical * 15,
                                                               /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                                               child: Column(
                                                                   crossAxisAlignment: CrossAxisAlignment
                                                                       .start,
                                                                   children: <Widget>[
                                                                     Container(
                                                                       padding: EdgeInsets.only(
                                                                           left: MediaQuery
                                                                               .of(context)
                                                                               .size
                                                                               .height * 0.00,
                                                                           right: 0,
                                                                           top: MediaQuery
                                                                               .of(context)
                                                                               .size
                                                                               .height * 0.0,
                                                                           bottom: MediaQuery
                                                                               .of(context)
                                                                               .size
                                                                               .height * 0.005),
                                                                       child: Row(
                                                                           mainAxisSize: MainAxisSize.max,
                                                                           mainAxisAlignment: MainAxisAlignment
                                                                               .start,
                                                                           crossAxisAlignment: CrossAxisAlignment
                                                                               .center,
                                                                           children: <Widget>[

                                                                             Expanded(
                                                                               child:
                                                                               Column(
                                                                                   mainAxisAlignment: MainAxisAlignment
                                                                                       .start,
                                                                                   crossAxisAlignment: CrossAxisAlignment
                                                                                       .start,
                                                                                   children: <Widget>[

                                                                                     Container(
                                                                                       padding: EdgeInsets
                                                                                           .only(
                                                                                           left: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.025,
                                                                                           right: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.025,
                                                                                           top: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.005,
                                                                                           bottom: MediaQuery
                                                                                               .of(context)
                                                                                               .size
                                                                                               .height *
                                                                                               0.010),
                                                                                       height: MediaQuery
                                                                                           .of(context)
                                                                                           .size
                                                                                           .height * 0.080,
                                                                                       child: Container(
                                                                                         decoration: BoxDecoration(
                                                                                           borderRadius: BorderRadius
                                                                                               .circular(
                                                                                               MediaQuery
                                                                                                   .of(
                                                                                                   context)
                                                                                                   .size
                                                                                                   .height *
                                                                                                   0.012),
                                                                                           color: Colors
                                                                                               .white,
                                                                                           boxShadow: [
                                                                                             BoxShadow(
                                                                                                 spreadRadius: 1),
                                                                                           ],
                                                                                         ),
                                                                                         padding: EdgeInsets
                                                                                             .only(
                                                                                             left: MediaQuery
                                                                                                 .of(context)
                                                                                                 .size
                                                                                                 .height *
                                                                                                 0.005,
                                                                                             right: MediaQuery
                                                                                                 .of(context)
                                                                                                 .size
                                                                                                 .height *
                                                                                                 0.015,
                                                                                             top: MediaQuery
                                                                                                 .of(context)
                                                                                                 .size
                                                                                                 .height *
                                                                                                 0.00),
                                                                                         // color: Colors.white,
                                                                                         child: Row(
                                                                                           mainAxisAlignment:
                                                                                           MainAxisAlignment
                                                                                               .spaceBetween,
                                                                                           children: <
                                                                                               Widget>[
                                                                                             Expanded(
                                                                                               child: DropdownButtonHideUnderline(
                                                                                                 child: ButtonTheme(
                                                                                                   alignedDropdown: true,
                                                                                                   child: DropdownButton<
                                                                                                       String>(
                                                                                                     isExpanded: true,
                                                                                                     value: subcategoryselectedvalue,
                                                                                                     iconSize: MediaQuery
                                                                                                         .of(
                                                                                                         context)
                                                                                                         .size
                                                                                                         .height *
                                                                                                         0.040,
                                                                                                     // icon: (null),
                                                                                                     style: TextStyle(
                                                                                                       color: Colors
                                                                                                           .black54,
                                                                                                       fontSize: MediaQuery
                                                                                                           .of(
                                                                                                           context)
                                                                                                           .size
                                                                                                           .height *
                                                                                                           0.022,
                                                                                                     ),
                                                                                                     hint: Text(
                                                                                                       'Sub - Category',
                                                                                                       overflow: TextOverflow
                                                                                                           .ellipsis,),
                                                                                                     onChanged: (
                                                                                                         String? newValue) {
                                                                                                       setState(() {
                                                                                                         subcategoryselectedvalue = newValue;



                                                                                                       });
                                                                                                     },
                                                                                                     items: procsubcategorylistMain
                                                                                                         ?.map((proceduresubcategory) {
                                                                                                       String slocname =
                                                                                                           proceduresubcategory.id ?? '';
                                                                                                       // print(slocname);
                                                                                                       return new DropdownMenuItem(
                                                                                                         child: new Text(
                                                                                                           proceduresubcategory.name !=
                                                                                                               null
                                                                                                               ? "${proceduresubcategory.name}"
                                                                                                               : "Category Name",
                                                                                                           overflow:
                                                                                                           TextOverflow
                                                                                                               .ellipsis,
                                                                                                         ),
                                                                                                         value: proceduresubcategory
                                                                                                             .id
                                                                                                             .toString(),
                                                                                                       );
                                                                                                     })?.toList() ??
                                                                                                         [],
                                                                                                   ),
                                                                                                 ),
                                                                                               ),
                                                                                             ),
                                                                                           ],
                                                                                         ),
                                                                                       ),
                                                                                     ),
                                                                                   ]
                                                                               ),
                                                                             ),

                                                                           ]),
                                                                     ),
                                                                   ]),
                                                             ),






                                                             //question 1
                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                             Container(
                                                               margin: EdgeInsets.all(MediaQuery.of(context).size.height * 0.0),
                                                               child: Column(
                                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                                 children: <Widget>[
                                                                   Container(
                                                                       padding: EdgeInsets.only(
                                                                           top: MediaQuery.of(context).size.height * 0.016,
                                                                           bottom: MediaQuery.of(context).size.height * 0.016,
                                                                           left: MediaQuery.of(context).size.height * 0.026),
                                                                       child: Text(
                                                                           "Procedure Type",
                                                                           style: TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.026,
                                                                             fontWeight: FontWeight.bold,
                                                                             color: Color(0xff025877),
                                                                           ))),
                                                                   Row(
                                                                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                     children: <Widget>[
                                                                       Row(
                                                                           mainAxisAlignment:
                                                                           MainAxisAlignment.spaceEvenly,
                                                                           children: <Widget>[
                                                                             new Radio(
                                                                               visualDensity: const VisualDensity(
                                                                                   horizontal: VisualDensity.minimumDensity,
                                                                                   vertical: VisualDensity.minimumDensity),
                                                                               value: 5,
                                                                               groupValue: _1questionvalue,
                                                                               onChanged: _handle1questionchanges,
                                                                             ),
                                                                             new Container(
                                                                               decoration: BoxDecoration(
                                                                                 borderRadius: BorderRadius.circular(10),
                                                                                 color: _1questionvalue == -1 ||
                                                                                     _1questionvalue == 0
                                                                                     ? Colors.white
                                                                                     : Colors.green,
                                                                                 boxShadow: [
                                                                                   BoxShadow(spreadRadius: 1),
                                                                                 ],
                                                                               ),
                                                                               //     width: MediaQuery.of(context).size.height * 0.070,
                                                                               padding: EdgeInsets.all(5.0),
                                                                               child: Row(
                                                                                   crossAxisAlignment:
                                                                                   CrossAxisAlignment.start,
                                                                                   mainAxisAlignment:
                                                                                   MainAxisAlignment.center,
                                                                                   children: <Widget>[
                                                                                     Container(
                                                                                       padding: EdgeInsets.symmetric(
                                                                                           vertical: 2, horizontal: 0),
                                                                                       child: Text(
                                                                                         'All Procedure',
                                                                                         style: _1questionvalue == -1 ||
                                                                                             _1questionvalue == 0
                                                                                             ? new TextStyle(
                                                                                             fontSize: 16.0,
                                                                                             fontWeight:
                                                                                             FontWeight.normal,
                                                                                             color: Colors.black)
                                                                                             : new TextStyle(
                                                                                             fontSize: 16.0,
                                                                                             // fontWeight: FontWeight.bold,
                                                                                             color: Colors.white),
                                                                                       ),
                                                                                     ),
                                                                                   ]),
                                                                             ),
                                                                           ]),
                                                                       Row(
                                                                           mainAxisAlignment:
                                                                           MainAxisAlignment.spaceEvenly,
                                                                           children: <Widget>[
                                                                             new Radio(
                                                                               visualDensity: const VisualDensity(
                                                                                   horizontal: VisualDensity.minimumDensity,
                                                                                   vertical: VisualDensity.minimumDensity),
                                                                               value: 0,
                                                                               groupValue: _1questionvalue,
                                                                               onChanged: _handle1questionchanges,
                                                                             ),
                                                                             new Container(
                                                                               decoration: BoxDecoration(
                                                                                 borderRadius: BorderRadius.circular(10),
                                                                                 color: _1questionvalue == -1 ||
                                                                                     _1questionvalue == 5
                                                                                     ? Colors.white
                                                                                     : Colors.teal,
                                                                                 boxShadow: [
                                                                                   BoxShadow(spreadRadius: 1),
                                                                                 ],
                                                                               ),
                                                                               //    width: MediaQuery.of(context).size.height * 0.06,
                                                                               padding: EdgeInsets.all(5.0),
                                                                               child: Row(
                                                                                   crossAxisAlignment:
                                                                                   CrossAxisAlignment.start,
                                                                                   mainAxisAlignment:
                                                                                   MainAxisAlignment.center,
                                                                                   children: <Widget>[
                                                                                     Container(
                                                                                       padding: EdgeInsets.symmetric(vertical: 2, horizontal: 0),
                                                                                       child: Text(
                                                                                         'Aasara Procedure',
                                                                                         style: _1questionvalue == -1 ||
                                                                                             _1questionvalue == 5
                                                                                             ? new TextStyle(
                                                                                             fontSize: 16.0,
                                                                                             fontWeight:
                                                                                             FontWeight.normal,
                                                                                             color: Colors.black)
                                                                                             : new TextStyle(
                                                                                             fontSize: 16.0,
                                                                                             // fontWeight: FontWeight.bold,
                                                                                             color: Colors.white),
                                                                                       ),
                                                                                     ),
                                                                                   ]),
                                                                             ),
                                                                           ]),
                                                                     ],
                                                                   ),
                                                                 ],
                                                               ),
                                                             ),
                                                   ),







                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                             Divider(),
                                                   ),



                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                             Container(
                                                               padding: EdgeInsets.only(
                                                                   left: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   right: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   top: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   bottom: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.0),
                                                               width: double.infinity,
                                                               // height: SizeConfig.blockSizeVertical * 15,
                                                               /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                                               child:

                                                               PCheckboxListTile(
                                                                 title: "IP",
                                                                 value: ipboolval,
                                                                 onChanged: (value){
                                                                   setState(() {
                                                                     ipboolval = value;
                                                                     // sendcheckboxval = ipboolval ?"IP" : "" ;
                                                                     print(sendcheckboxval);

                                                                   });
                                                                 }
                                                                 ,),
                                                             ),
                                                   ),


                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                              Divider(),
                                                   ),



                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                             Container(
                                                               padding: EdgeInsets.only(
                                                                   left: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   right: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   top: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   bottom: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.0),
                                                               width: double.infinity,
                                                               // height: SizeConfig.blockSizeVertical * 15,
                                                               /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                                               child:

                                                               PCheckboxListTile(
                                                                 title: "Short Term",
                                                                 value: shorttermboolval,
                                                                 onChanged: (value){
                                                                   setState(() {
                                                                     shorttermboolval = value;
                                                                     // sendcheckboxval = shorttermboolval ? sendcheckboxval + "," + "ST" :  sendcheckboxval + "," + "" ;
                                                                     print(sendcheckboxval);
                                                                   });
                                                                 }
                                                                 ,),
                                                             ),
                                                   ),



                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                             Divider(),
                                                   ),






                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                             Container(
                                                               padding: EdgeInsets.only(
                                                                   left: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   right: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   top: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.005,
                                                                   bottom: MediaQuery
                                                                       .of(context)
                                                                       .size
                                                                       .height * 0.0),
                                                               width: double.infinity,
                                                               // height: SizeConfig.blockSizeVertical * 15,
                                                               /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                                               child:

                                                               PCheckboxListTile(
                                                                 title: "Day Care",
                                                                 value: daycareboolval,
                                                                 onChanged: (value){
                                                                   setState(() {
                                                                     daycareboolval = value;
                                                                     // sendcheckboxval = daycareboolval ? sendcheckboxval + "," + "DC" :  sendcheckboxval + "," + "";
                                                                     print(sendcheckboxval);
                                                                   });
                                                                 }
                                                                 ,),
                                                             ),
                                                   ),



                                                   Visibility(
                                                       visible:
                                                       myschemetype == "Aarogyasri"  ? true : false,
                                                       child:
                                                             Divider(),
                                                   ),


















                                                           ]),
                                                     ),
                                                   ),
                                                 ),


                                                 SizedBox(height: MediaQuery
                                                     .of(context)
                                                     .size
                                                     .height * 0.012),





                                                 Container(
                                                     margin: EdgeInsets.symmetric(
                                                         vertical: MediaQuery.of(context).size.height * 0.010,
                                                         horizontal: MediaQuery.of(context).size.height * 0.0),
                                                     alignment: Alignment.center,
                                                     padding: const EdgeInsets.only(left: 0.0),
                                                     child: Row(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         mainAxisAlignment: MainAxisAlignment.end,
                                                         children: <Widget>[
                                                           Container(
                                                             width: MediaQuery.of(context).size.height * 0.160,
                                                             margin: EdgeInsets.only(
                                                                 left: MediaQuery.of(context).size.height * 0.020,
                                                                 right: MediaQuery.of(context).size.height * 0.020,
                                                                 bottom: MediaQuery.of(context).size.height * 0.003,
                                                                 top: MediaQuery.of(context).size.height * 0.003),
                                                             decoration: BoxDecoration(
                                                                 borderRadius:
                                                                 BorderRadius.circular(MediaQuery.of(context).size.height * 0.028),
                                                                 gradient: LinearGradient(
                                                                     begin: Alignment.centerLeft,
                                                                     end: Alignment.centerRight,
                                                                     stops: [
                                                                       0.5,
                                                                       0.9
                                                                     ],
                                                                     colors: [
                                                                       Colors.grey,
                                                                       Colors.grey
                                                                     ])),
                                                             alignment: Alignment.center,
                                                             padding: const EdgeInsets.only(left: 0.0),
                                                             // height:
                                                             // MediaQuery.of(context).size.height * 0.070,
                                                             // child: FlatButton(
                                                             //   onPressed: () async {
                                                             //
                                                             //
                                                             //
                                                             //
                                                             //     setState(() {
                                                             //
                                                             //       subcategoryselectedvalue = null;
                                                             //       procsubcategorylistMain.clear();
                                                             //       categoryselectedvalue = null;
                                                             //       _1questionvalue = -1;
                                                             //       _1questionvaluesend = "";
                                                             //        ipboolval = false;
                                                             //        shorttermboolval = false;
                                                             //        daycareboolval = false;
                                                             //
                                                             //     });
                                                             //
                                                             //
                                                             //
                                                             //
                                                             //     // Navigator.of(context, rootNavigator: true).pop('dialog');
                                                             //
                                                             //     // validateentriesatsubmit();
                                                             //   },
                                                             //   child: Text("Clear",
                                                             //       textAlign: TextAlign.center,
                                                             //       style: TextStyle(
                                                             //           color: Colors.white,
                                                             //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                                                             // ),
                                                             child : TextButton(
                                                               onPressed: () async {
                                                                 setState(() {
                                                                   subcategoryselectedvalue = null;
                                                                   procsubcategorylistMain.clear();
                                                                   categoryselectedvalue = null;
                                                                   _1questionvalue = -1;
                                                                   _1questionvaluesend = "";
                                                                   ipboolval = false;
                                                                   shorttermboolval = false;
                                                                   daycareboolval = false;
                                                                 });

                                                                 // Navigator.of(context, rootNavigator: true).pop('dialog');
                                                                 // validateentriesatsubmit();
                                                               },
                                                               child: Text(
                                                                 "Clear",
                                                                 textAlign: TextAlign.center,
                                                                 style: TextStyle(
                                                                   color: Colors.white,
                                                                   fontSize: MediaQuery.of(context).size.height * 0.026,
                                                                 ),
                                                               ),
                                                             ),

                                                           ),
                                                           Container(
                                                             width: MediaQuery.of(context).size.height * 0.160,
                                                             margin: EdgeInsets.only(
                                                                 left: MediaQuery.of(context).size.height * 0.020,
                                                                 right: MediaQuery.of(context).size.height * 0.020,
                                                                 bottom: MediaQuery.of(context).size.height * 0.003,
                                                                 top: MediaQuery.of(context).size.height * 0.003),
                                                             decoration: BoxDecoration(
                                                                 borderRadius:
                                                                 BorderRadius.circular(MediaQuery.of(context).size.height * 0.028),
                                                                 gradient: LinearGradient(
                                                                     begin: Alignment.centerLeft,
                                                                     end: Alignment.centerRight,
                                                                     stops: [0.5, 0.9],
                                                                     colors: [
                                                                       Colors.blue,
                                                                       Colors.blue
                                                                     ])),
                                                             alignment: Alignment.center,
                                                             // child: FlatButton(
                                                             //   onPressed: () async {
                                                             //
                                                             //     Navigator.pop(context, "value");
                                                             //
                                                             //     _setState(() {
                                                             //
                                                             //       sendcheckboxval = ipboolval ?  "IP" : "";
                                                             //       print(sendcheckboxval);
                                                             //
                                                             //       sendcheckboxval = shorttermboolval ? sendcheckboxval + "," + "ST" :  sendcheckboxval  + "" ;
                                                             //       print(sendcheckboxval);
                                                             //
                                                             //       sendcheckboxval = daycareboolval ? sendcheckboxval + "," + "DC" :  sendcheckboxval + "";
                                                             //       print(sendcheckboxval);
                                                             //
                                                             //       displaycasefinallistmain.clear();
                                                             //       displayfinallistmainaftersearch.clear();
                                                             //       getprocedurelist.clear();
                                                             //
                                                             //       loadmoreval = 0;
                                                             //
                                                             //       DoAPICallwithFilters();
                                                             //
                                                             //
                                                             //     });
                                                             //
                                                             //
                                                             //
                                                             //
                                                             //
                                                             //
                                                             //   /*  setState(() {
                                                             //
                                                             //       sendcheckboxval = ipboolval ?  "IP" : "";
                                                             //       print(sendcheckboxval);
                                                             //
                                                             //       sendcheckboxval = shorttermboolval ? sendcheckboxval + "," + "ST" :  sendcheckboxval  + "" ;
                                                             //       print(sendcheckboxval);
                                                             //
                                                             //       sendcheckboxval = daycareboolval ? sendcheckboxval + "," + "DC" :  sendcheckboxval + "";
                                                             //       print(sendcheckboxval);
                                                             //     });*/
                                                             //
                                                             //
                                                             //   },
                                                             //   child: Text("Done",
                                                             //       textAlign: TextAlign.center,
                                                             //       style: TextStyle(
                                                             //           color: Colors.white,
                                                             //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                                                             // ),
                                                             child : TextButton(
                                                               onPressed: () async {
                                                                 Navigator.pop(context, "value");

                                                                 _setState!(() {
                                                                   sendcheckboxval = ipboolval ? "IP" : "";
                                                                   print(sendcheckboxval);

                                                                   sendcheckboxval = shorttermboolval ? sendcheckboxval + "," + "ST" : sendcheckboxval + "";
                                                                   print(sendcheckboxval);

                                                                   sendcheckboxval = daycareboolval ? sendcheckboxval + "," + "DC" : sendcheckboxval + "";
                                                                   print(sendcheckboxval);

                                                                   displaycasefinallistmain.clear();
                                                                   displayfinallistmainaftersearch.clear();
                                                                   getprocedurelist.clear();

                                                                   loadmoreval = 0;

                                                                   DoAPICallwithFilters();
                                                                 });
                                                               },
                                                               child: Text(
                                                                 "Done",
                                                                 textAlign: TextAlign.center,
                                                                 style: TextStyle(
                                                                   color: Colors.white,
                                                                   fontSize: MediaQuery.of(context).size.height * 0.026,
                                                                 ),
                                                               ),
                                                             ),

                                                           ),
                                                         ]
                                                     )
                                                 ),






                                               ],
                                             ),
                                           ),
                                         ),
                                       ),


                                     );





































                                 }
                             );



                           });
                     }







                 /*  if(myschemetype == "Aarogyasri"){
                     // myselectedschemetypesend ==  "asri" ;

                     _showMultiplefilterDialog();


                     *//*ProfileSettingsDialog(
                       proccategorylistmain: proccategorylistmain,
                       onChanged: () {
                         setState(() {

                           print("triggered");

                         });
                       },
                     );*//*



                   } else if (myschemetype == "Aarogya Raksha"){
                     // myselectedschemetypesend ==  "aarogya" ;
                     customalert.showBeneficiary(context, proccategorylistmain, "aarogya");
                   } else if (myschemetype == "Employee Health Scheme"){
                     // myselectedschemetypesend ==  "ehs" ;
                     customalert.showBeneficiary(context, proccategorylistmain, "ehs");
                   } else {
                     final snackBar = SnackBar(content: Text("Please Select Scheme to get Categories"), backgroundColor: Colors.deepOrange);
                     ScaffoldMessenger.of(context).showSnackBar(snackBar);
                   }*/




                   }),

















              ),
            ),
          ]),



    Visibility(
    visible:
    displayfinallistmainaftersearch.length > 0 ? true : false,
    child:

          Container(
            padding:  EdgeInsets.symmetric(horizontal:  MediaQuery.of(context).size.height * 0.007, vertical: 0.0),
            child: Card(
              child: Container(
                child: TextFormField(
                  autofocus: false,
                  controller: searchEditTextController,
                  // inputFormatters:[LengthLimitingTextInputFormatter(15), FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9 ]'))],
                  inputFormatters:[ FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9. ]'))],
                  keyboardType: TextInputType.text,
                  onChanged: (value) {
                    print('First text field: $value');

                    if(value.length >=3 || value.length == 0 )
                    {
                      filterSearchResults(value);
                    }



                    /*setState(() {

                                    // filterSearchResults(value);
                                  });*/
                  },
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                        borderSide: BorderSide(color: Colors.grey)),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal:  MediaQuery.of(context).size.height * 0.022, vertical:  MediaQuery.of(context).size.height * 0.016),
                    hintText: "Search",
                    // border: InputBorder.none,
                    prefixIcon: IconButton(
                        onPressed: () {}, icon: Icon(Icons.search)),
                  ),
                ),
              ),
            ),
          ),
    ),






          Container(
            padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.height * 0.007,
                vertical: MediaQuery.of(context).size.height * 0.004),
            color: Colors.white,
            child:/* Card(
              elevation: 0.0,
              color: Colors.blue[100],
              child:*/

            Container(
              child: Column(
                children: <Widget>[


                  ListView.builder(

                    physics: ScrollPhysics(),
                    // physics: const AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: displayfinallistmainaftersearch.length,
                    itemBuilder: (BuildContext context, int index) {
                      ProcedureList getdetails = displayfinallistmainaftersearch[index];





                      return


                        Container(
                          margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.002,
                              right: MediaQuery.of(context).size.height * 0.002,
                              top: MediaQuery.of(context).size.height * 0.0,
                              bottom: MediaQuery.of(context).size.height * 0.005),
                          /* padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.005,
                      right: MediaQuery.of(context).size.height * 0.025,
                      top: MediaQuery.of(context).size.height * 0.020,
                      bottom: MediaQuery.of(context).size.height * 0.020),*/
                          child:


                          Card(
                            elevation: 0.0,
                            color: Colors.blueGrey[100],
                            child:

                            ExpansionTile(
                              // key: PageStorageKey<String>(this.widget.headerTitle),

                              title: Container(
                                  width: double.infinity,

                                  child: Text(getdetails.procedureName ?? '',style: TextStyle( color: Color(0xff025877)  ,
                                      fontWeight: FontWeight.bold , fontSize: MediaQuery.of(context).size.height * 0.026),)),

                              // trailing: (isExpand)?Icon(Icons.arrow_drop_down,size: 32,color: Colors.pink,):Icon(Icons.arrow_drop_up,size: 32,color: Colors.blue),

                              /*     onExpansionChanged: (value){
                            setState(() {
                              isExpand=value;
                            });
                          },*/


                              children: [

                                Padding(
                                  padding: const EdgeInsets.all(0.0),
                                  child: InkWell(
                                    onTap: (){

                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration:BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.all(Radius.circular(4)),
                                          border: Border.all(color: Colors.black38)
                                      ),
                                      child:


                                      Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: <Widget>[






                                            Container(
                                              padding: EdgeInsets.only(
                                                  left:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.005,
                                                  right: 0,
                                                  top:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.010,
                                                  bottom:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.005),
                                              child: Column(
                                                  mainAxisSize:
                                                  MainAxisSize.max,
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                                  children: <Widget>[
                                                    Text(
                                                      "Category :",
                                                      style: TextStyle(
                                                          color:
                                                          Colors.black45,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                    Text(
                                                      // getdetails.category != null
                                                      //     ? getdetails.category
                                                      //     : "NA",
                                                        getdetails.category ?? "NA",
                                                      style: TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                  ]),
                                            ),




                                            Container(
                                              padding: EdgeInsets.only(
                                                  left:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.005,
                                                  right: 0,
                                                  top:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.0,
                                                  bottom:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.010),
                                              child: Column(
                                                  mainAxisSize:
                                                  MainAxisSize.max,
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                                  children: <Widget>[
                                                    Text(
                                                      "Sub Category :",
                                                      style: TextStyle(
                                                          color:
                                                          Colors.black45,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                    Text(
                                                      getdetails.subCategory != null
                                                          ? getdetails.subCategory!
                                                          : "NA",
                                                      style: TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                  ]),
                                            ),




                                            Container(
                                              padding: EdgeInsets.only(
                                                  left:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.005,
                                                  right: 0,
                                                  top:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.0,
                                                  bottom:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.010),
                                              child: Column(
                                                  mainAxisSize:
                                                  MainAxisSize.max,
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                                  children: <Widget>[
                                                    Text(
                                                      "Package Amount",
                                                      style: TextStyle(
                                                          color:
                                                          Colors.black45,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                    Text(
                                                      getdetails.packageAmount != null
                                                          ? getdetails.packageAmount!
                                                          : "NA",
                                                      style: TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                  ]),
                                            ),




                                            Container(
                                              padding: EdgeInsets.only(
                                                  left:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.005,
                                                  right: 0,
                                                  top:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.0,
                                                  bottom:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.010),
                                              child: Column(
                                                  mainAxisSize:
                                                  MainAxisSize.max,
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                                  children: <Widget>[
                                                    Text(
                                                      "Aasara Amount",
                                                      style: TextStyle(
                                                          color:
                                                          Colors.black45,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                    Text(
                                                      getdetails.aasaraAmount != null
                                                          ? getdetails.aasaraAmount!
                                                          : "NA",
                                                      style: TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontSize: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.022),
                                                    ),
                                                  ]),
                                            ),







                                          ]
                                      ),

                                    ),
                                  ),
                                )


                              ],
                            ),
                          ),
                        );












                    },
                  ),
                ],
              ),
            ),
          ),
          // ),












    Visibility(
    visible:
    displayfinallistmainaftersearch.length > 0 ? true : false,
    child:

          Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[

                Container(
                  width: MediaQuery.of(context).size.height * 0.240,
                  height:MediaQuery.of(context).size.height * 0.070,
                  margin: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.020,
                      right: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.003,
                      top: MediaQuery.of(context).size.height * 0.003),
                  decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.015),
                      gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          stops: [0.5, 0.9],
                          colors: [
                            Color(0xff025877),
                            Color(0xff025877),
                          ])),
                  alignment: Alignment.center,
                  // child: FlatButton(
                  //   onPressed: () async {
                  //
                  //     // DoAPICall();
                  //
                  //     loadmoreval = loadmoreval + 1 ;
                  //     DoAPICallwithFilters();
                  //
                  //
                  //   },
                  //   child: Text("Load More",
                  //       textAlign: TextAlign.center,
                  //       style: TextStyle(
                  //           color: Colors.white,
                  //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                  // ),
                  child : TextButton(
                    onPressed: () async {
                      // DoAPICall();

                      loadmoreval = loadmoreval + 1;
                      DoAPICallwithFilters();
                    },
                    child: Text(
                      "Load More",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: MediaQuery.of(context).size.height * 0.026,
                      ),
                    ),
                  ),

                ),


              ]
          ),
    ),


























        ],
      ),
    );
  }












  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {

      // displayfinallistmainaftersearch.clear();

      if (intenet != null && intenet) {

        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");

        if(myschemetype == null || myschemetype == "Aarogyasri" )
        {
          var user = await apiService.getProcedurelist("asri");


          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';;
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();

        }else if ( myschemetype == "Aarogya Raksha" ){


          var user = await apiService.getProcedurelist("aarogya");


          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();



        }else {



          var user = await apiService.getProcedurelist("ehs");


          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });



          progressDialog?.dismiss();

        }



        /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }















  void ProcedureCateList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        if(myschemetype == null || myschemetype == "Aarogyasri" )
        {


          var user = await apiService.ProcedureCategoryList("asri");
          try {
            if (user.getprocedurecategorylist.isEmpty) {
              setState(() {
                proccategorylistmain = user.getprocedurecategorylist;
              });
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            proccategorylistmain = user.getprocedurecategorylist;
          });


        }

        else if ( myschemetype == "Aarogya Raksha" ){


          var user = await apiService.ProcedureCategoryList("aarogya");
          try {
            if (user.getprocedurecategorylist.isEmpty) {
              setState(() {
                proccategorylistmain = user.getprocedurecategorylist;
              });
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            proccategorylistmain = user.getprocedurecategorylist;
          });

        }

        else {



          var user = await apiService.ProcedureCategoryList("ehs");
          try {
            if (user.getprocedurecategorylist.isEmpty) {
              setState(() {
                proccategorylistmain = user.getprocedurecategorylist;
              });
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            proccategorylistmain = user.getprocedurecategorylist;
          });



        }









      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }








  void GetSubCategory(String categorycodeval) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (myschemetype == null || myschemetype == "Aarogyasri") {







          var user = await apiService.GetProcedureSubCategoryList("asri", categorycodeval);
          try {
            if (user.getproceduresubcategorylist.isEmpty) {

              _setState!(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });

             /* setState(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });*/

              progressDialog?.dismiss();
              Fluttertoast.showToast(msg: 'Data Found', toastLength: Toast.LENGTH_LONG);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              Fluttertoast.showToast(msg: errormessage, toastLength: Toast.LENGTH_LONG);
            }
          }

          _setState!(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
          });


         /* setState(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
            print(procsubcategorylistMain);

          });*/

          progressDialog?.dismiss();















        } else if ( myschemetype == "Aarogya Raksha" ) {








          var user = await apiService.GetProcedureSubCategoryList("aarogya", categorycodeval);
          try {
            if (user.getproceduresubcategorylist.isEmpty) {

              _setState!(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });

              /* setState(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });*/

              progressDialog?.dismiss();
              Fluttertoast.showToast(msg: 'Data Found', toastLength: Toast.LENGTH_LONG);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              Fluttertoast.showToast(msg: errormessage, toastLength: Toast.LENGTH_LONG);
            }
          }

          _setState!(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
          });


          /* setState(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
            print(procsubcategorylistMain);

          });*/

          progressDialog?.dismiss();












        }




        else {






          var user = await apiService.GetProcedureSubCategoryList("ehs", categorycodeval);
          try {
            if (user.getproceduresubcategorylist.isEmpty) {

              _setState!(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });

              /* setState(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });*/

              progressDialog?.dismiss();
              Fluttertoast.showToast(msg: 'Data Found', toastLength: Toast.LENGTH_LONG);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              Fluttertoast.showToast(msg: errormessage, toastLength: Toast.LENGTH_LONG);
            }
          }

          _setState!(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
          });


          /* setState(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
            print(procsubcategorylistMain);

          });*/

          progressDialog?.dismiss();








        }
















      }else {
        progressDialog?.dismiss();

        Fluttertoast.showToast(msg: 'No Internet Connectivity', toastLength: Toast.LENGTH_LONG);


      }
    });
  }





















  void DoAPICallwithFilters() {

    /*displayfinallistmainaftersearch.clear();
    displaycasefinallistmain.clear();*/

    connectivityservice.checkconnectivity().then((intenet) async {

      print(myschemetype);
      print(categoryselectedvalue);
      print(subcategoryselectedvalue);
      print(_1questionvaluesend);
      print(sendcheckboxval);


      if (intenet != null && intenet) {

        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");

        if( myschemetype == "Aarogyasri" )
        {
          var user = await apiService.getProcedurelistwithfilters("asri", "$loadmoreval" ,categoryselectedvalue ?? '' ,  subcategoryselectedvalue ?? ''   , _1questionvaluesend ==  null ? "" : _1questionvaluesend , sendcheckboxval  );


          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < (getprocedurelist?.length ?? 0) ; i++) {
                  displayfinallistmainaftersearch.add((getprocedurelist[i] ));
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage),   backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();

        }else if ( myschemetype == "Aarogya Raksha" ){


          var user = await apiService.getProcedurelistwithfilters("aarogya", "$loadmoreval" , categoryselectedvalue ==  null ? "" : categoryselectedvalue! ,  subcategoryselectedvalue ==  null ? "" : subcategoryselectedvalue!   , _1questionvaluesend ==  null ? "" : _1questionvaluesend  , sendcheckboxval );


          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();



        }else {



          var user = await apiService.getProcedurelistwithfilters("ehs", "$loadmoreval" , categoryselectedvalue ==  null ? "" : categoryselectedvalue! ,  subcategoryselectedvalue ==  null ? "" : subcategoryselectedvalue!   , _1questionvaluesend ==  null ? "" : _1questionvaluesend , sendcheckboxval );


          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage),  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });



          progressDialog?.dismiss();

        }



        /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }























}



















































