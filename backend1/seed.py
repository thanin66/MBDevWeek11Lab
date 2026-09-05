"""Run with: python manage.py shell < seed.py
Creates a demo user (student01/test1234) and two sample bookings."""
from django.contrib.auth.models import User
from trips.models import Booking

if not User.objects.filter(username='student01').exists():
    User.objects.create_user('student01', email='student01@example.com', password='test1234')

Booking.objects.get_or_create(destination_name='Tokyo', start_date='2026-10-01', end_date='2026-10-05', price=35000)
Booking.objects.get_or_create(destination_name='Chiang Mai', start_date='2026-11-10', end_date='2026-11-12', price=4500)
print('Seed complete: student01 / test1234')
