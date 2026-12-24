Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118449;
	b=jb3b7shXmimzJq0Gzb2HoavCuF2ZQuaxH8u500qniBYY7TNDkIDZIN9Dc1fvkyzpbp85
	 jAbzjeBw3sRaccgKlStUvls6de/qmLezCsBf14xWMD11/lHlpoPnQEj4FOIv+r29VjFvH
	 9fxjpJOEkh5YVIX6VpQ1O3+PDlVumMu+LmYC1GAHLbHcUEHrYy1wfQAJE+gPoYaVCllXA
	 1d7bZesTOZbrXbZOXUI5lt5ZkI96qOKnMtsnQouCzN2unzkkaY/+mcXDoZMfkNCWQkWqB
	 lc6p95alIloR5awwQiVpuxIvjP0bgJDhY7NVQulryZx6l70tRmQFUk+BAOqhLiVihow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118449;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=V/XqIe7vqy1huXjkY4/MlWxpQeJQQX4EUWJ19A01ngk=;
	b=KK2tzvAYvHRMiEmCV4Mt/rh321hkAj5AyQVvIrKN5UFCzogNNOkuX2ofyGBQREQwgMMJ
	 1UZ0rmWRHWxVb3DFzYXjmmVgFmNHCWS5e/qZwBZyMOqbR9Y2Yr4IL/nIy26XbBe3YVbDT
	 cDLA/AN6/OH90HADc+4jwIsX9PqOFyv5cRjEIxxQd/XjrP/Emavv37PxTezfIdPhkNECP
	 Y2UTH5bDTz5qZn/qQ33k1XMek5EHszTcHUrC9VHuQMR0VGwYLtf401l24Nzn5pZb0IEYa
	 MWvF80Rr8PQFRP/Sf7OGMkPZDm4S+FiIjwE+y4wzbxUhtKM3Jps7oEx+ax3Shn86vuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=KyGZVNnk;
	arc=none smtp.remote-ip=156.224.83.191
Received: from mail-m83191.xmail.ntesmail.com (mail-m83191.xmail.ntesmail.com [156.224.83.191])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3C8606A31A;
	Thu, 24 Dec 2026 13:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=KyGZVNnk
Received: from [10.0.66.4] (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722369a79;
	Thu, 24 Dec 2026 21:20:35 +0800 (GMT+08:00)
Message-ID: <ebb64b2b-cd69-4b07-8a03-a706ea356fb1@leap-io-kernel.com>
Date: Thu, 24 Dec 2026 21:20:33 +0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] scsi: leapraid: deadlock between adapter_reset_mutex and
 leapraid_clean_active_fw_evt()
To: Keqin Zhang <2024302183046@whu.edu.cn>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179791928684.243262.12331260322423663305@whu.edu.cn>
From: Dongdong Hao <doubled@leap-io-kernel.com>
In-Reply-To: <179791928684.243262.12331260322423663305@whu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a835e96503aekunmc76d4f0f514891
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0xKVkodHR1JTUIfShhOTlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVQk
	JJTkpVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=KyGZVNnkGPWp/NesEmhzauqKaCK/i5aEHZ2iZv68pkiZyNupsm/TBZd+WqzMezT2awTop9bJr5HunFJxTpI0d/hD+0FE6x9/zNS9VtR7pTpc3ssfS1l9Xu9IcAgKMtfJxtyQNTKwNooX5NgzJ8HBI2nRMJOqgk8XkrfJveZ8KqfOtGkUci8Bbf16m9nY4eZOdjYmXyCI8+WE2nWYmLCO4oHBMYKV8Cm81wuSEwqOuvwizkL+h7owh8FmWFKHBGcXh1QWUoaH13cbfNXvG7WpMpf6WTCsy8eLBxDRBhDCK+J3Uhpt3cLZww11WPQ1iRtw/pJFz1lqaI0A200PD3+G2g==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=V/XqIe7vqy1huXjkY4/MlWxpQeJQQX4EUWJ19A01ngk=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/22 14:01, Keqin Zhang 写道:
> Hi,
> 
> During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
> deadlock between adapter->reset_desc.adapter_reset_mutex in
> leapraid_hard_reset_handler() and cancel_work_sync() in
> leapraid_clean_active_fw_evt().
> 
> I am sending this as a bug report rather than a patch because simply
> skipping cancel_work_sync() during hard reset allows active firmware
> event work (including LEAPRAID_EVT_REMOVE_DEAD_DEV /
> leapraid_hardreset_async_logic()) to run concurrently with controller
> reset and topology scanning.
> 
> 1. Deadlock paths
> -----------------
> Thread A enters leapraid_hard_reset_handler()
> (drivers/scsi/leapraid/leapraid_func.c:6689) and holds
> adapter_reset_mutex across leapraid_clean_active_fw_evt():
> 
>   leapraid_hard_reset_handler()
>   -> mutex_lock(&adapter->reset_desc.adapter_reset_mutex)
>      (leapraid_func.c:6696)
>   -> leapraid_clean_active_cmds() (leapraid_func.c:6743, :634)
>     -> leapraid_clean_active_fw_evt()
>        (leapraid_func.c:637, :3054)
>       -> cancel_work_sync(&fw_evt->work)
>          (leapraid_func.c:3071 on dequeued fw_evt, and
>           leapraid_func.c:3086 on adapter->fw_evt_s.cur_evt)
> 
> Meanwhile, Thread B runs on the ordered workqueue
> adapter->fw_evt_s.fw_evt_thread in leapraid_run_fw_evt_work()
> (leapraid_func.c:2995) -> leapraid_fw_work() (leapraid_func.c:5112).
> Any firmware event handler that calls leapraid_hard_reset_handler() on
> command timeout or error recovery blocks on adapter_reset_mutex held by
> Thread A.  For example:
> 
>   leapraid_run_fw_evt_work() (leapraid_func.c:2995)
>   -> leapraid_fw_work() (leapraid_func.c:5112)
>     -> leapraid_set_led() (leapraid_func.c:5151, :5039)
>       -> leapraid_send_enc_cmd() (leapraid_func.c:5058, :4987)
>         -> leapraid_hard_reset_handler() (leapraid_func.c:5030)
>           -> mutex_lock(&adapter->reset_desc.adapter_reset_mutex)
>              (leapraid_func.c:6696)
> 
> Two paths in leapraid_clean_active_fw_evt() trigger this deadlock:
> 1) Lines 3077-3088 explicitly take adapter->fw_evt_s.cur_evt and call
>    cancel_work_sync(&fw_evt->work) whenever cur_evt_task != current.
>    When cur_evt is blocked on adapter_reset_mutex inside
>    leapraid_hard_reset_handler(), Thread A deadlocks waiting for
>    cur_evt to exit.
> 2) Even for items on fw_evt_list, there is a window after
>    fw_evt_thread starts executing leapraid_run_fw_evt_work() and before
>    leapraid_fw_work() assigns cur_evt under fw_evt_lock (:5118-5121)
>    where leapraid_next_fw_evt() (:3070) can dequeue fw_evt and call
>    cancel_work_sync(&fw_evt->work) (:3071) on the active work item.
> 
> 2. Why a simple change is non-trivial
> -------------------------------------
> Skipping cancel_work_sync() on cur_evt during hard reset avoids waiting
> for a blocked event worker, but if cur_evt is already executing
> LEAPRAID_EVT_REMOVE_DEAD_DEV -> leapraid_hardreset_async_logic()
> (leapraid_func.c:5146, :4969) or another topology/device event, it
> would continue mutating sas_dev_list / raid_volume_list and
> shost_recover_async concurrently with leapraid_hard_reset_handler()'s
> post-reset topology rebuild (:6757-6766).  Conversely, checking
> shost_recovering before acquiring adapter_reset_mutex in
> leapraid_hard_reset_handler() introduces a TOCTOU race and breaks
> callers that rely on adapter_reset_mutex to wait for the active reset
> to finish.
> 
> 3. Possible fix directions
> --------------------------
> 1) Avoid calling leapraid_hard_reset_handler() synchronously from
>    fw_evt_thread (for example, queue an async reset request or bail out
>    when shost_recovering is already set and let the active reset finish
>    cleaning up), or
> 2) During reset (as opposed to remove/shutdown where host_removing is
>    set and adapter_reset_mutex is not held), use non-blocking
>    cancel_work() on queued items and coordinate cur_evt completion
>    (especially LEAPRAID_EVT_REMOVE_DEAD_DEV) outside
>    adapter_reset_mutex.
> 
> I have not reproduced this on hardware; it was found by code inspection
> against v7.4-rc4.  Maintainer guidance on the preferred synchronization
> design would be appreciated.
> 
> Thanks.

Hi Keqin,

Thanks for the detailed report.

We had also noticed this potential deadlock in leapraid while
looking into similar issues in mpt3sas discussed on the mailing
list.

The key observation here is that the deadlock involves two
concurrent hard reset requests, one from the firmware event
worker and the other from a different execution context.

We have carefully considered both approaches you suggested.
However, both would introduce additional complexity into the
existing reset and recovery paths.

We believe that hard reset requests from the firmware event
worker should always yield to an ongoing reset initiated by
another thread.

Specifically, we would use mutex_trylock() only when
leapraid_hard_reset_handler() is called from the firmware event
worker, while retaining the existing mutex_lock() behavior for
all other callers.

This approach should break the circular dependency while
preserving the existing reset serialization and synchronous
firmware event cleanup.

Further comments and suggestions are welcome.

Thanks,
Dongdong
