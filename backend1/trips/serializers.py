from rest_framework import serializers
from rest_framework_simplejwt.serializers import TokenObtainPairSerializer

from .models import Booking


class BookingSerializer(serializers.ModelSerializer):
    class Meta:
        model = Booking
        fields = ['id', 'destination_name', 'start_date', 'end_date', 'price']


class MyTokenObtainPairSerializer(TokenObtainPairSerializer):
    """Adds a couple of custom claims to the access token payload."""

    @classmethod
    def get_token(cls, user):
        token = super().get_token(user)
        token['username'] = user.username
        token['email'] = user.email
        return token
