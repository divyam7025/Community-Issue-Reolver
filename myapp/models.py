from django.db import models

# Create your models here.
class Login(models.Model):
    login_id = models.AutoField(primary_key=True)
    username = models.CharField(max_length=50)
    password = models.TextField()
    Usertype = models.CharField(max_length=50)
    status = models.CharField(max_length=50)

    class Meta:
        db_table = 'tbl_login'
        
   
class UserRegister(models.Model):
    user_id = models.AutoField(primary_key=True)
    login = models.ForeignKey(Login, on_delete=models.CASCADE)
    name = models.CharField(max_length=50)
    phone = models.BigIntegerField(null=True)
    email = models.EmailField(max_length=50)
    address = models.TextField()

    class Meta:
        db_table = 'tbl_user'
        


class WorkerCategory(models.Model):
    category_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=100, unique=True)
    description = models.TextField(blank=True, null=True)

    class Meta:
        db_table = 'tbl_worker_category'

    def __str__(self):
        return self.name


class State(models.Model):
    state_id = models.AutoField(primary_key=True)
    state_name = models.CharField(max_length=100, unique=True)

    class Meta:
        db_table = 'tbl_state'

    def __str__(self):
        return self.state_name


class District(models.Model):
    district_id = models.AutoField(primary_key=True)
    state = models.ForeignKey(State, on_delete=models.CASCADE)
    district_name = models.CharField(max_length=100)

    class Meta:
        db_table = 'tbl_district'

    def __str__(self):
        return self.district_name


class WorkerRegister(models.Model):
    worker_id = models.AutoField(primary_key=True)
    login = models.ForeignKey('Login', on_delete=models.CASCADE)
    name = models.CharField(max_length=50)
    phone = models.CharField(max_length=15, null=True, blank=True)
    email = models.EmailField(max_length=50)
    address = models.TextField()

    state = models.ForeignKey(State, on_delete=models.SET_NULL, null=True, blank=True)
    district = models.ForeignKey(District, on_delete=models.SET_NULL, null=True, blank=True)
    place = models.CharField(max_length=50, null=True, blank=True)

    category = models.ForeignKey(WorkerCategory, on_delete=models.CASCADE, null=True, blank=True)

    class Meta:
        db_table = 'tbl_worker'

    def __str__(self):
        return self.name


class Complaint(models.Model):
    complaint_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE)
    category = models.ForeignKey(WorkerCategory, on_delete=models.SET_NULL, null=True)
    subject = models.CharField(max_length=200)
    complaint = models.TextField()
    assigned_worker = models.ForeignKey(WorkerRegister, null=True, blank=True, on_delete=models.SET_NULL)
    state = models.ForeignKey(State, on_delete=models.SET_NULL, null=True, blank=True)
    district = models.ForeignKey(District, on_delete=models.SET_NULL, null=True, blank=True)
    place = models.CharField(max_length=255, null=True, blank=True)
    image = models.FileField(upload_to='complaint_images/', blank=True, null=True)

    status_choices = (
        ('Pending', 'Pending'),
        ('In Progress', 'In Progress'),
        ('Resolved', 'Resolved'),
        ('Rejected', 'Rejected'),
    )
    status = models.CharField(max_length=20, choices=status_choices, default='Pending')
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.subject} - {self.user.name}"

class Feedback(models.Model):
    fd_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE,null=True)
    date = models.DateTimeField(auto_now_add=True)
    feedback = models.TextField(null=True)
    reply = models.TextField(null=True, blank=True)

    class Meta:
        db_table = 'tbl_feedback'