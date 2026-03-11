from django.shortcuts import render,HttpResponse,redirect,get_object_or_404
from .models import *
from django.db.models import Q
from django.contrib import messages
from django.contrib.auth import authenticate
from datetime import date,datetime,timedelta
from django.contrib.auth import logout
from django.utils.timezone import now
from django.http import JsonResponse
from django.contrib.auth.decorators import login_required

# Create your views here.
today = date.today()




def index(request):
    return render(request,'index.html')

def log(request):
    return render(request,'login.html')

def about(request):
    return render(request,'user/about.html')


def register(request):
    return render(request,'user_register.html')

# def worker_register(request):
#     categories = WorkerCategory.objects.all()
#     return render(request, 'master/worker_registration.html', {'categories': categories})

def login_action(request):
    u = request.POST.get("username")
    p = request.POST.get("password")
    obj = authenticate(username=u, password=p)

    if obj is not None:
        if obj.is_superuser == 1:
            # Admin
            request.session['aname'] = u
            request.session['slogid'] = obj.id
            return redirect('admin_home')
        else:
            # Invalid user for non-admin
            messages.add_message(request, messages.INFO, 'Invalid User.')
            return redirect('log')
    else:
        newp = p
        try:
            obj1 = Login.objects.get(username=u, password=newp)

            if obj1.Usertype == "User":
                # User
                if obj1.status == "Approved":
                    request.session['uname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('user_home')
                elif obj1.status == "Not Approved":
                    messages.add_message(request, messages.INFO, 'Waiting For Approval.')
                    return redirect('log')
                else:
                    messages.add_message(request, messages.INFO, 'Invalid User.')
                    return redirect('log')

            elif obj1.Usertype == "Worker":
                # worker
                if obj1.status == "Approved":
                    request.session['wname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('worker_home')
                elif obj1.status == "Not Approved":
                    messages.add_message(request, messages.INFO, 'Waiting For Approval.')
                    return redirect('log')
                else:
                    messages.add_message(request, messages.INFO, 'Invalid User.')
                    return redirect('log')

          

        except Login.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Invalid User.')
            return redirect('log')
        


        
def user_action(request):
    username = request.POST.get("username")
    data = {
       'username_exists': Login.objects.filter(username=username).exists(),
       'error': "Username Already Exists"
    }

    if data["username_exists"] == False:
        # Register User
        tbl1 = Login()
        tbl1.username = username
        tbl1.password = request.POST.get("password")
        tbl1.Usertype = "User"
        tbl1.status = "Approved"
        tbl1.save()

        # Create UserRegister record
        obj = Login.objects.get(username=username, password=tbl1.password)
        u = UserRegister()
        u.login_id = obj.login_id
        u.name = request.POST.get("Name")
        u.phone = request.POST.get("phone")
        u.email = request.POST.get("Email")
        u.address = request.POST.get("Address")
        u.save()

        messages.add_message(request, messages.INFO, 'User Registered successfully.')
        return redirect('register')
    else:
        messages.add_message(request, messages.INFO, 'Username already exists. Registration failed.')
        return redirect('register')


def user_home(request):
    if 'uname' in request.session:
        data=UserRegister.objects.get(login_id= request.session['slogid'])
        request.session['user_id']=data.user_id
        return render(request,'user/index.html',{'data':data})
    else:
      return redirect('log')
  
  
def worker_action(request):
    if request.method == "POST":
        username = request.POST.get("username")

        if Login.objects.filter(username=username).exists():
            messages.error(request, "Username already exists")
            return redirect('worker_action')

        # Create Login
        login = Login.objects.create(
            username=username,
            password=request.POST.get("password"),
            Usertype="Worker",
            status="Approved"
        )

        # Create Worker
        WorkerRegister.objects.create(
            login=login,
            name=request.POST.get("name"),
            phone=request.POST.get("phone"),
            email=request.POST.get("email"),
            address=request.POST.get("address"),
            state_id=request.POST.get("state"),
            district_id=request.POST.get("district"),
            place=request.POST.get("place"),
            category_id=request.POST.get("category")
        )

        messages.success(request, "Worker Registered Successfully")
        return redirect('worker_action')

    # GET request
    context = {
        'categories': WorkerCategory.objects.all(),
        'states': State.objects.all(),
        'districts': District.objects.all(),   # 🔥 THIS WAS MISSING
    }
    return render(request, 'master/worker_registration.html', context)



def worker_home(request):
    if 'wname' in request.session:
        worker_data = WorkerRegister.objects.get(login_id=request.session['slogid'])
        return render(request, 'worker/index.html', {'worker_data': worker_data})
    else:
        return redirect('log')
 

def admin_home(request):
    if 'aname' in request.session:
     return render(request,'master/index.html')
    else:
      return redirect('log')
  
def admin_view_workers(request):
    if 'aname' not in request.session:
        return redirect('log')

    workers = WorkerRegister.objects.select_related(
        'login', 'state', 'district', 'category'
    )

    return render(request, 'master/view_workers.html', {
        'workers': workers
    })  

def common_logout(request):
    logout(request)
    request.session.delete()
    return redirect('log')

def add_worker_category(request):
    if 'aname' not in request.session:
        return redirect('log')

    if request.method == 'POST':
        name = request.POST.get('name')
        description = request.POST.get('description')

        if WorkerCategory.objects.filter(name__iexact=name).exists():
            messages.error(request, f"Category '{name}' already exists.")
            return redirect('add_worker_category')

       
        category = WorkerCategory(
            name=name,
            description=description
        )
        category.save()

        messages.success(request, "Worker Category Added Successfully!")
        return redirect('add_worker_category')

    return render(request, 'master/add_category.html')

def view_worker_category(request):
    categories = WorkerCategory.objects.all()
    return render(request, 'master/view_worker_category.html', {'categories': categories})
   
def delete_category(request, category_id):
    if 'aname' not in request.session:
        return redirect('log')

    category = WorkerCategory.objects.get(category_id=category_id)
    category.delete()
    messages.success(request, 'Deleted successfully..')
    return redirect('view_worker_category')

def edit_category(request, category_id):
    if 'aname' not in request.session:
        return redirect('log')

    category = WorkerCategory.objects.get(category_id=category_id)
    return render(request, 'master/edit_category.html', {'category': category})



def update_category(request):
    if 'aname' not in request.session:
        return redirect('user_login') 
    if request.method == 'POST':
        category =WorkerCategory.objects.get(category_id=request.POST.get('category_id'))
        category.name = request.POST.get('name')
        category.description = request.POST.get('description')
        category.save()
        return redirect('view_worker_category')

    
def user_list(request):
    users = UserRegister.objects.all()
    return render(request, 'master/user_list.html', {'users': users})


def add_state(request):
    if request.method == "POST":
        state_name = request.POST.get('state_name')

        if State.objects.filter(state_name=state_name).exists():
            messages.error(request, "State already exists")
        else:
            State.objects.create(state_name=state_name)
            messages.success(request, "State added successfully")
            return redirect('add_state')

    states = State.objects.all()
    return render(request, 'master/add_state.html', {'states': states})

def add_district(request):
    states = State.objects.all()

    if request.method == "POST":
        state_id = request.POST.get('state')
        district_name = request.POST.get('district_name')

        if District.objects.filter(
            state_id=state_id,
            district_name=district_name
        ).exists():
            messages.error(request, "District already exists in this state")
        else:
            District.objects.create(
                state_id=state_id,
                district_name=district_name
            )
            messages.success(request, "District added successfully")
            return redirect('add_district')

    districts = District.objects.select_related('state')
    return render(request, 'master/add_district.html', {
        'states': states,
        'districts': districts
    })



def complaint_register(request):
    if request.method == "POST":
        Complaint.objects.create(
            user=UserRegister.objects.get(login=request.session['slogid']),
            category_id=request.POST.get('category'),
            subject=request.POST.get('subject'),
            complaint=request.POST.get('complaint'),
            state_id=request.POST.get('state'),
            district_id=request.POST.get('district'),
            place=request.POST.get('place'),
            image=request.FILES.get('image')
        )

        messages.success(request, "Complaint submitted successfully")
        return redirect('complaint_register')

    context = {
        'categories': WorkerCategory.objects.all(),
        'states': State.objects.all(),
        'districts': District.objects.all(),
    }
    return render(request, 'user/add_complaint.html', context)

# def user_complaints_view(request):
#     if 'slogid' in request.session:
#         # slogid is your Login.login_id, get UserRegister linked to it
#         try:
#             user_register = UserRegister.objects.get(login_id=request.session['slogid'])
#         except UserRegister.DoesNotExist:
#             # user not found, maybe redirect to login or show error
#             return redirect('log')

#         complaints = Complaint.objects.filter(user=user_register).order_by('-created_at')

#         context = {
#             'complaints': complaints
#         }
#         return render(request, 'master/view_complaint.html', context)
#     else:
#         # Not logged in
#         return redirect('log')

def new_complaints(request):
    # admin login check
    if 'aname' not in request.session:
        return redirect('log')

    complaints = Complaint.objects.filter(
        status='Pending'
    ).order_by('-created_at')

    return render(request, 'master/view_complaint.html', {
        'complaints': complaints
    })



def admin_completed_complaints(request):
    if 'aname' not in request.session:
        return redirect('log')

    complaints = Complaint.objects.filter(
        status='Resolved'
    ).order_by('-created_at')

    return render(request, 'master/completed_complaints.html', {
        'complaints': complaints
    })
    
 

def assign_worker_view(request, complaint_id):

    # Get Complaint
    try:
        complaint = Complaint.objects.get(complaint_id=complaint_id)
    except Complaint.DoesNotExist:
        return redirect('admin_completed_complaints')

    if request.method == "POST":
        worker_id = request.POST.get('worker_id')

        if worker_id:
            try:
                worker = WorkerRegister.objects.get(worker_id=worker_id)
                complaint.assigned_worker = worker
                complaint.status = 'In Progress'   # Important
                complaint.save()
            except WorkerRegister.DoesNotExist:
                pass

        return redirect('admin_completed_complaints')

    # Filter workers by category (better logic)
    workers = WorkerRegister.objects.filter(
        category=complaint.category
    )

    return render(request, 'master/assign_worker.html', {
        'complaint': complaint,
        'workers': workers,
    })
    
def worker_assigned_complaints(request):
    slogid = request.session.get('slogid')

    if not slogid:
        return redirect('log')

    try:
        worker = WorkerRegister.objects.get(login_id=slogid)
    except WorkerRegister.DoesNotExist:
        return redirect('log')

    complaints = Complaint.objects.filter(
        assigned_worker=worker,
        status='In Progress'
    )

    return render(request, 'worker/assigned_complaints.html', {
        'complaints': complaints
    })
    
    


def worker_update_complaint(request, complaint_id):
    slogid = request.session.get('slogid')

    if not slogid:
        return redirect('log')

    try:
        worker = WorkerRegister.objects.get(login_id=slogid)
    except WorkerRegister.DoesNotExist:
        return redirect('log')

    try:
        complaint = Complaint.objects.get(
            complaint_id=complaint_id,
            assigned_worker=worker
        )
    except Complaint.DoesNotExist:
        return redirect('worker_assigned_complaints')

    if request.method == "POST":
        complaint.status = request.POST.get("status")
        complaint.complaint = request.POST.get("description")

        if request.FILES.get("image"):
            complaint.image = request.FILES.get("image")

        complaint.save()
        return redirect('worker_assigned_complaints')

    return render(request, 'worker/update_complaint.html', {
        'complaint': complaint
    })
def worker_completed_complaints(request):
    slogid = request.session.get('slogid')

    if not slogid:
        return redirect('log')

    try:
        worker = WorkerRegister.objects.get(login_id=slogid)
    except WorkerRegister.DoesNotExist:
        return redirect('log')

    complaints = Complaint.objects.filter(
        assigned_worker=worker,
        status='Resolved'
    )

    return render(request, 'worker/completed_complaints.html', {
        'complaints': complaints
    })
    
    
def user_complaints_view(request):
    slogid = request.session.get('slogid')

    # user login check
    if not slogid or 'uname' not in request.session:
        return redirect('log')

    try:
        user_register = UserRegister.objects.get(login_id=slogid)
    except UserRegister.DoesNotExist:
        return redirect('log')

    complaints = Complaint.objects.filter(
        user=user_register
    ).order_by('-created_at')

    return render(request, 'user/view_complaint.html', {
        'complaints': complaints
    })




def feedback(request):
    if 'uname' not in request.session:
        return redirect('user_login') 
    try:
        user = UserRegister.objects.get(login_id=request.session['slogid'])
    except UserRegister.DoesNotExist:
        messages.error(request, "User not found.")
        return redirect('user_login')

    if request.method == 'POST':
        feedback_text = request.POST.get("feedback")
        if feedback_text:
            Feedback.objects.create(
                feedback=feedback_text,
                date=now(),
                user=user
            )
            messages.success(request, 'Feedback submitted successfully!')
            return redirect('feedback')  # Redirect to avoid re-submission on refresh
        else:
            messages.error(request, 'Feedback cannot be empty!')

    data = Feedback.objects.filter(user=user).order_by('-date') 
    return render(request, 'user/feedback.html', {'data': data})


def reply_feedback(request):
    if 'aname' in request.session:
        if request.method == 'POST':
            fd_id = request.POST.get('fd_id')
            reply = request.POST.get('reply')
            
            Feedback.objects.filter(fd_id=fd_id).update(reply=reply)
            messages.success(request, 'Reply submitted successfully.')
            return redirect('reply_feedback') 
            
        else:
            data = Feedback.objects.all() 
            return render(request, 'master/feedback_views.html', {'data': data})
    else:
        return redirect('log')
    
from django.shortcuts import render, redirect
from django.contrib import messages
from .models import WorkerRegister, Login  # adjust import path as needed

def worker_profile(request):
    if 'slogid' not in request.session:
        return redirect('log')  # Not logged in

    try:
        worker = WorkerRegister.objects.get(login_id=request.session['slogid'])
    except WorkerRegister.DoesNotExist:
        messages.error(request, "Worker profile not found.")
        return redirect('log')

    if request.method == "POST":
        # Update worker profile details
        worker.name = request.POST.get("name", worker.name)
        worker.phone = request.POST.get("phone", worker.phone)
        worker.email = request.POST.get("email", worker.email)
        worker.address = request.POST.get("address", worker.address)
        worker.state_id = request.POST.get("state", worker.state_id)
        worker.district_id = request.POST.get("district", worker.district_id)
        worker.place = request.POST.get("place", worker.place)
        worker.category_id = request.POST.get("category", worker.category_id)
        worker.save()

        messages.success(request, "Profile updated successfully.")
        return redirect('worker_profile')

    # GET: render form with existing worker data
    context = {
        'worker': worker,
        'categories': WorkerCategory.objects.all(),
        'states': State.objects.all(),
        'districts': District.objects.filter(state_id=worker.state_id) if worker.state_id else District.objects.none(),
    }
    return render(request, 'worker/worker_profile.html', context)



