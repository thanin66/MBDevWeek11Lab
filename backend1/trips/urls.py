from django.urls import path

from .views import BookingListView, MeView

urlpatterns = [
    path('bookings/', BookingListView.as_view(), name='booking-list'),
    path('me/', MeView.as_view(), name='me'),
]
