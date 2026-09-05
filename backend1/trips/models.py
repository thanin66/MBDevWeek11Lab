from django.db import models


class Booking(models.Model):
    destination_name = models.CharField(max_length=120)
    start_date = models.DateField()
    end_date = models.DateField()
    price = models.DecimalField(max_digits=10, decimal_places=2)

    def __str__(self):
        return f"{self.destination_name} ({self.start_date} - {self.end_date})"
