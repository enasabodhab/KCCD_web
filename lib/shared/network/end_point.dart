import '../../Save_thing.dart';



const BaseUrl = 'http://127.0.0.1:8000/api/';

const LOGIN='auth/login';
const ADDADMIN='AddAdmin';
const UpdateAdminInformation='UpdateAdminInformation';
const GETALLADMIN='GetAllAdmins';
const GETPROGRAMBYID='GetProgrambyID';
const SetKCCDProgramWorkTimes='SetKCCDProgramWorkTimes';
const SetMaxProgramVolunteers='SetMaxProgramVolunteers';
const UpdateMaxProgramVolunteers='UpdateMaxProgramVolunteers';
const GetVolunteerRequestByID='GetVolunteerRequestByID';
const RejectVolunteerRequest='RejectVolunteerRequest';
const GetAllVolunteerRequests='GetAllVolunteerRequests';
const AcceptVolunteerRequest='AcceptVolunteerRequest';
const DeleteAdmin='DeleteAdmin';
const ClearKCCDProgramWorkTimes='ClearKCCDProgramWorkTimes';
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


const String ADD_SECTION = 'library-sections/Add_Section';
const GETALLSECTIONS = 'library-sections/Show_All_Section';
const ShowOneBookByID='showOneBookByID';
const DeleteBook='DeleteBook';
const DeleteSection ='library-sections/deleteSection';











/////////////// الكفالة
const SearchByNameOrNumber='SearchByNameOrNumber';
const CreateFamilySponsorshipRequest='CreateFamilySponsorshipRequest';
const GetAllSponsorshipRequests='GetAllSponsorshipRequests';
const GetSponsorshipRequestByID='GetSponsorshipRequestByID';
const ActivateDetection='ActivateDetection';
// const CreateFamilySponsorshipRequest='CreateFamilySponsorshipRequest';
// const GetAllSponsorshipRequests='GetAllSponsorshipRequests';
// const GetSponsorshipRequestByID='GetSponsorshipRequestByID';
//


const String GetAllFamilies = "GetAllFamilies";
const String GetFamilyByID='GetFamilyByID';









/////////////////////  المكتبة
const String ShowRequestSubscription = "subscription/requests";
const String deleteRequestSubscription = "subscription/delete";
const String ApproveRequestSubscription = "subscription/approve";

const String showSubscribeUsersInLibrary = "subscriptions";
const String cancelSubscribeForUser = "subscriptions/cancel";
const String renewSubscribeForUser = "subscriptions/renew";
