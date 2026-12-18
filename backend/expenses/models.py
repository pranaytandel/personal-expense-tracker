from django.db import models

# Create your models here.

class Expenses(models.Model):
    title = models.CharField(max_length = 100)
    amount = models.DecimalField(max_digits = 10 , decimal_places = 2)
    category = models.CharField(max_length = 50)
    date = models.DateField()
    description = models.TextField(blank = True , null = True)


    def __stc__(self):
        return self.title
  