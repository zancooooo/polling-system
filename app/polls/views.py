from typing import List

from asgiref.sync import sync_to_async
from ninja import Router

from .models import Poll
from .schema import PollOut

router = Router()


@router.get("/polls", response=List[PollOut])
async def poll_list(request):
    polls = await sync_to_async(list)(Poll.objects.all())
    return polls
