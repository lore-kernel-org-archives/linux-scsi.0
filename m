Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616961;
	b=tZ1TprpaYh/VYV07SS5Zwt0afaSqWHqszV42Pu9ptG2geJ81dQvm1nJ5KWlmnaCSup9C
	 gqOHnC6E+AGDc1WV7Z2R/btFJ4oyzjdEArFKubkDInELx+izLglh07SbwldCtNwMPtSdP
	 JqaqfokOoDUpSVTQN64B/TumvR2ownu42Lq10ev2mGI+MCgFMdqkWmCMq6Uggf3M4E9pq
	 mDlXNsP600CSn27QEebtoZcbt0biqH4eGQrsRSoPfTRZRzlPA6Lgx1ClfV/GhmkyC0Kp5
	 PCSuSEIPEHVAZc6MNked575Y+73Upwh7eJ9Ke9TgylC9HFkOW7nlaP5/jxW79sxxOQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616961;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rTT6PuW0kU/mqiAmJ1fHYCkQf72vBDXVvz1X+lWTW+A=;
	b=qaaZvZaCUkOx+mjuBtXrH7Rjq7K4OvF6Bi3fz5slLZ3Nb8tBDi1UtAFUE3lkIjPEEpjd
	 SmnBhGlJKEW4rObh7U7pLKMwENZD2bNeHlPS0GUdLtp8srZqAXbqXPMK58eOR1iifoyyV
	 YIkRBMZBMINX96IN9fwgzKAfh/fGxk1TxnLjGumRMu/AtMj+i9zhJrX4rEPWM8DXXlJDx
	 oNYG1+OzPCxdGSFsEqtUTMX33ZhUXtpkwASbg7iQf6Gpz7HSURUw8jvKDE8yFcgtY3MSz
	 SoguBdpR5fqUBzi2/cNxi+BteDx28dAOkqvvhCuU+6oyAldxUMNeDCzFNDF8/jL+ESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="GDe/Gvy0";
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A77B606A6A4
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 18:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A77B606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GDe/Gvy0
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=p1ez+mYBZH3cnD3heTB4Trk5/OBALPMKuFMWMEFPODg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797616958; v=1; x=1798221758;
 b=GDe/Gvy0SHscsdJcglho1Ublitdbnr+RumU13osld9qts5ZUQGfsyojHmXUElnUd/gKe/Nzv
 33TFzHzLUGlwabDbHzW82XDahAaGS9LL/X7/cg846ciBpyVseFzQ2Jft3Jj6DMAeHq6ZkWL3XGZ
 SBOYhlpS29GQ8vear3fVSZSs=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id e38ece32bb06f2bd;
	Fri, 18 Dec 2026 18:02:38 +0000
X-Mizu-Trace-ID: e38ece32bb06f2bd
X-Migadu-Flow: FLOW_OUT
Message-ID: <9488201b-d962-4acc-8302-82d250b2c27c@linux.dev>
Date: Fri, 18 Dec 2026 18:02:34 +0000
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
Subject: Re: [PATCH] scsi: hisi_sas: Don't hold hisi_hba->lock in the v1 CQ
 interrupt handler
To: Sasha Levin <sashal@kernel.org>, Xingui Yang <yangxingui@huawei.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
References: <20261218164812.3544432-1-sashal@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261218164812.3544432-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 16:48, Sasha Levin wrote:
> cq_interrupt_v1_hw() holds hisi_hba->lock across its completion loop, and
> hisi_sas_slot_index_free(), called from slot_complete_v1_hw() through
> hisi_sas_slot_task_free(), takes it again for each reserved IPTT. v1 uses
> those for TMFs and SMP requests, so the first such completion, such as the
> ABORT TASK SET sent at disk probe, deadlocks in the interrupt handler.
> 
> The index helpers lock the IPTT bitmap themselves, the slot lists have
> their own lock and the read pointer is per queue, so drop the lock as the
> v2 handler does.
> 
> Found with slockdep.
> 
> Fixes: e85d93b21267 ("scsi: hisi_sas: Use device lock to protect slot alloc/free")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Note that I really feel that support can be dropped for HW like this. 
This is now quite old and was only used for an early development 
platform, and has since been succeeded by v2 and v3 HW.

But the HiSilicon SoC maintainer can decide on these issues.

> ---
> This leaves the hard-IRQ vs process-context use of hisi_hba->lock and
> sas_dev->lock in hisi_sas_main.c alone. That is a separate problem and
> needs a threaded v1 CQ handler or irqsave locking.
> 
> If I read the code right, no v1 controller has completed a TMF or SMP
> request without hanging since v4.18. If nobody uses v1 any more, removing
> the driver may be the better fix.
> 
>   drivers/scsi/hisi_sas/hisi_sas_v1_hw.c | 2 --
>   1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
> index 5fcb8d5002f52..be241e90b19b3 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
> @@ -1491,7 +1491,6 @@ static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
>   			hisi_hba->complete_hdr[queue];
>   	u32 rd_point = cq->rd_point, wr_point;
>   
> -	spin_lock(&hisi_hba->lock);
>   	hisi_sas_write32(hisi_hba, OQ_INT_SRC, 1 << queue);
>   	wr_point = hisi_sas_read32(hisi_hba,
>   			COMPL_Q_0_WR_PTR + (0x14 * queue));
> @@ -1522,7 +1521,6 @@ static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
>   	/* update rd_point */
>   	cq->rd_point = rd_point;
>   	hisi_sas_write32(hisi_hba, COMPL_Q_0_RD_PTR + (0x14 * queue), rd_point);
> -	spin_unlock(&hisi_hba->lock);
>   
>   	return IRQ_HANDLED;
>   }

