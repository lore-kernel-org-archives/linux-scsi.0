Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525830;
	b=Bo6oJiuLWRpNTGSGu0BGLEPVZ/fkYKkFQdJbnulp0xo2sctmS1INhccQJ/rB5WoAL+EX
	 lsExzXyLxNa5gBT6qZ16Nm75keLMflidHk2ss7XM30H5V8UVosXYe24RAMMHaOPW2NMjm
	 3eS/nTwGwK33xvxAh66yFmpfgGPhJqzAH+F0hrW05tHZq2iYR4VWLoLIzzXCSIThgknFW
	 wEGUTFGCHatZ0n6s4BPShFEjI067ve59i3Tg8ncr+wBM3QUc5PbymayUuh6sfwGJxFPR1
	 WIDt7YWb72ADbIKEIZ7KB22RBBqeQxlavsEiCquM+3Y2cw+dX0wdhcTHtmEcJi3Erzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525830;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=QOfCHQL7RLfZQ8rH4ygBMOTeJ/CZgxcKrX0aBj/Qx+k=;
	b=SAsgj+Cw2Lei/6jcNdBDSSx2tUpN/OIqSvUTNBCCLAglQ7VPQUPX/Iw5g1v8Bm5LtgRc
	 Di2vT007z1w/kEys5U1JOnpYw3n0uWkiMyJ4r3ii5R6xeyuQTkvWOHoJK7qxE409IfNc9
	 G+5sVD2ZQulZvB2YIl1fe44psSWZejqhz4F3PPikivVubA+lNiFkC80sn7LYyX6j9VWIR
	 S1qrVHq4bTLzL9yCClmjoOVxaUaNKFbonQtmH/MI+MmI6MHV2E9U5txo2T1CiiVlbVv3C
	 gE73axHSHzLdqgqc3dO3ryx7CUSw8kN6huqtqN3oTz073Q6/CTHb8+biEykNT6Qn1yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=b3fAD+XU;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79978606A31F;
	Tue, 29 Dec 2026 06:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79978606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=b3fAD+XU
Received: from [192.168.1.70] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id E294320B7166;
	Mon, 28 Dec 2026 22:30:21 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E294320B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798525824;
	bh=QOfCHQL7RLfZQ8rH4ygBMOTeJ/CZgxcKrX0aBj/Qx+k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=b3fAD+XU/ehLSk+9f0HmAMHHqxnCwUB5i0QNhsIlvy5NiRu1e1dAhpnBL2S6MpsNC
	 ahPbPSVjEtTk1E9j7ymr4O0J0O8+Cb1QvWxM2IJx5O6WOZPUVLRNjkN1iGz8yoqHrv
	 DXKRYIWIYXKNk6D1f6NzSZuBiiTZXLLQqPsXfp64=
Message-ID: <edf0dff8-0f61-4109-9e3f-a30fc44a045c@linux.microsoft.com>
Date: Tue, 29 Dec 2026 12:00:22 +0530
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
Subject: Re: [PATCH] scsi: storvsc: Destroy the error workqueue after closing
 the channel
To: Yuho Choi <oss.patchbox@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>,
 linux-scsi@vger.kernel.org, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222040714.1229230-2-oss.patchbox@gmail.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261222040714.1229230-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/2026 9:37 AM, Yuho Choi wrote:
> storvsc_remove() destroys handle_error_wq before storvsc_dev_remove()
> closes the VMBus channel, and the channel callback queues work on it
> until then: a host ENUMERATE_BUS or REMOVE_DEVICE packet, or a failed
> I/O completed during scsi_remove_host(), makes it call queue_work() on
> the freed workqueue.
> 
> Destroy the workqueue after the channel is closed.
> 
> Fixes: 436ad9413353 ("scsi: storvsc: Allow only one remove lun work item to be issued per lun")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> There is no reproduction test. The race needs host packets during remove,
> and QEMU has no VMBus storage device.
> 
> Late work cannot send I/O on the closing channel: scsi_remove_host()
> has left the host in SHOST_DEL, so scans are refused, scsi_host_get()
> fails and no devices are left to look up.
> 
> Compile-tested only: make W=1 drivers/scsi/storvsc_drv.o on mkp
> 7.5/scsi-queue 60a37fefc2cf (x86_64), no new warnings.
> 
>   drivers/scsi/storvsc_drv.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
> index 625db97d1a03..52a10ff42ad0 100644
> --- a/drivers/scsi/storvsc_drv.c
> +++ b/drivers/scsi/storvsc_drv.c
> @@ -2157,9 +2157,9 @@ static void storvsc_remove(struct hv_device *dev)
>   		fc_remove_host(host);
>   	}
>   #endif
> -	destroy_workqueue(host_dev->handle_error_wq);
>   	scsi_remove_host(host);
>   	storvsc_dev_remove(dev);
> +	destroy_workqueue(host_dev->handle_error_wq);
>   	scsi_host_put(host);
>   }
>   
> 
> base-commit: 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e

Similar logic exists in probe as well, please check and extend support
in this patch.

Regards,
Naman

