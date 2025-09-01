import '../../Save_thing.dart';



const BaseUrl = 'https://kccd.bitfusiontec.com/api/';
const ImageBaseUrl = 'https://kccd.bitfusiontec.com';


//////////////////////////////سوبر ادمن

const LOGIN='auth/login';
const ADDADMIN='AddAdmin';
const UpdateAdminInformation='UpdateAdminInformation';
const GETALLADMIN='GetAllAdmins';
const GETPROGRAMBYID='GetProgrambyID';
const SetKCCDProgramWorkTimes='SetKCCDProgramWorkTimes';
const SetMaxProgramVolunteers='SetMaxProgramVolunteers';
const UpdateMaxProgramVolunteers='UpdateMaxProgramVolunteers';
const DeleteAdmin='DeleteAdmin';
const ClearKCCDProgramWorkTimes='ClearKCCDProgramWorkTimes';
const GetAllTasks='super-admin/all-tasks';





//////////////////////المتطوعين
const GetVolunteerRequestByID='GetVolunteerRequestByID';
const RejectVolunteerRequest='RejectVolunteerRequest';
const GetAllVolunteerRequests='GetAllVolunteerRequests';
const AcceptVolunteerRequest='AcceptVolunteerRequest';
const GetAllJoiningRequests='GetAllJoiningRequests';
const GetJoiningRequestByID='GetJoiningRequestByID';
const AcceptJoiningRequest='AcceptJoiningRequest';
const RejectJoiningRequest='RejectJoiningRequest';
const GetAllVolunteers='GetAllVolunteers';
const GetVolunteerByID='GetVolunteerByID';
const AddVolunteerToProgram='AddVolunteerToProgram';
const RemoveVolunteerFromProgram='RemoveVolunteerFromProgram';
const DeleteVolunteerPermanently='DeleteVolunteerPermanently';
const CreateTask='CreateTask';
const GetMyCreatedTasks='GetMyCreatedTasks';
const AssignTaskToVolunteers='AssignTaskToVolunteers';
const DeleteTask='DeleteTask';
const GetTaskByID='GetTaskByID';
const GetVolunteerTasksForAdmin='GetVolunteerTasksForAdmin';














/////////////// الكفالة
const SearchByNameOrNumber='SearchByNameOrNumber';
const CreateFamilySponsorshipRequest='CreateFamilySponsorshipRequest';
const GetAllSponsorshipRequests='GetAllSponsorshipRequests';
const GetSponsorshipRequestByID='GetSponsorshipRequestByID';
const ActivateDetection='ActivateDetection';
const AddShop='AddShop';
const GetAllShops='GetAllShops';
const GetShopByID='GetShopByID';
const UpdateShop='UpdateShop';
const ActivateShop='ActivateShop';
const DeactivateShop='DeactivateShop';
const GetAllCoupons='GetAllCoupons';
const AddCoupon='AddCoupon';
const UpdateCoupon='UpdateCoupon';
const GetSponsorshipTaskByID='GetSponsorshipTaskByID';
const GetAllSponsorshipTasks='GetAllSponsorshipTasks';
const getStationeryItems='getStationeryItems';
const addItem='addItem';
const updateItemQuantity='updateItemQuantity';
const String CREATE_SCHOOL_BAG = 'createSchoolBag';
const String GETSCHOOLBAGS = "getSchoolBags";





const String GetAllFamilies = "GetAllFamilies";
const String GetFamilyByID='GetFamilyByID';
const GetCheckList='GetCheckList';
const GetCheckListByID='GetCheckListByID';
const SubmitCheckList='SubmitCheckList';











/////////////////////  المكتبة
const String ShowRequestSubscription = "subscription/requests";
const String deleteRequestSubscription = "subscription/delete";
const String ApproveRequestSubscription = "subscription/approve";

const String showSubscribeUsersInLibrary = "subscriptions";
const String cancelSubscribeForUser = "subscriptions/cancel";
const String renewSubscribeForUser = "subscriptions/renew";
const String BorrowingsReturn = "borrowings/return";
const String GetBorrowedBook = "borrowings/admin/borrowed-books";
const String GetBorrowedBooksReport = "borrowings/all";
const String AddBook = "books";


const String ADD_SECTION = 'library-sections/Add_Section';
const GETALLSECTIONS = 'library-sections/Show_All_Section';
const ShowOneBookByID='showOneBookByID';
const DeleteBook='DeleteBook';
const DeleteSection ='library-sections/deleteSection';