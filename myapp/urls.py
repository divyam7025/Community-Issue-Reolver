from django.contrib import admin
from django.urls import path
from .import views

urlpatterns = [
    path('',views.index,name="index"),
    path("log/",views.log, name="log"),
    path("register/",views.register, name="register"),
    path("login_action/",views.login_action, name="login_action"),
    path("user_action/",views.user_action, name="user_action"),
    path("user_home/",views.user_home, name="user_home"),
    path("worker_action/",views.worker_action, name="worker_action"),
    path("worker_home/",views.worker_home, name="worker_home"),
    path("admin_home/",views.admin_home, name="admin_home"),
    path("common_logout/",views.common_logout, name="common_logout"),
    path("about/",views.about, name="about"),
  
    path("add_worker_category/",views.add_worker_category, name="add_worker_category"),
    path("view_worker_category/", views.view_worker_category, name="view_worker_category"),
    path('edit_category/<int:category_id>/', views.edit_category, name='edit_category'),
    path('delete_category/<int:category_id>/', views.delete_category, name='delete_category'),
    path("update_category/",views.update_category, name="update_category"),
    path("user_list/",views.user_list, name="user_list"),
  
    path('add_state/', views.add_state, name='add_state'),
    path('add_district/', views.add_district, name='add_district'),
    path("complaint_register/", views.complaint_register, name="complaint_register"),
    path("new_complaints/", views.new_complaints, name="new_complaints"),
   path('assign_worker/<int:complaint_id>/', views.assign_worker_view, name='assign_worker'),
    path('worker_assigned_complaints/', views.worker_assigned_complaints, name='worker_assigned_complaints'),
   path('worker_update_complaint/<int:complaint_id>/', views.worker_update_complaint, name='worker_update_complaint'),
    path("worker_completed_complaints/", views.worker_completed_complaints, name="worker_completed_complaints"),
    path('admin_completed_complaints/', views.admin_completed_complaints, name='admin_completed_complaints'),
    path("user_complaints_view/",views.user_complaints_view, name="user_complaints_view"),
    path("feedback/", views.feedback, name="feedback"),
    path("reply_feedback/", views.reply_feedback, name="reply_feedback"),
    path("worker_profile/", views.worker_profile, name="worker_profile"),
    path('admin_view_workers/', views.admin_view_workers, name='admin_view_workers'),

    
   
   
   

   
    
    
    

]