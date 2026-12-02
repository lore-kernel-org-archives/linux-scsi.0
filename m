Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223631;
	b=G70R2lg7vhnmPan+Z6/vnDNJNmcQWX31JSreef/LvdIkxYwTbZKxjVWjbceF6e632NK1
	 VgNon2TZeL+ZU/ktg0AOsB38x7cU41G9AELskuXXJkY9SXmnILkZNlpRtFG7PYPiIms9Z
	 4bvuaAWKUzxXkq7SOdXzdLJubEw1zzgY40r7wGnMr772FemmrZGzwO2nKJ6Dc/OUXnYBv
	 GJobkZY6SAfy0+fg470JQOusWw1NzMRjkHrDhLruGKe/QGtESFQo5HV6y+UFTg8TtT+wC
	 qkKoV7olRav2fM1gcudYm1Cou7kHTyPlOHBPk0RGNRNxEcn1DgkOGL5m7YxExCJYKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yMnZ6ApNTe6dW37HQCcDmIaVJfXq9v5sF/lDdhj5Qcc=;
	b=myJMc2QklBZ7QPm0WJUl4IrPxI5y6pnLuSP7fp4nmsxgMz1X8qlOd9oEIEGVcpDbp/Jq
	 A0EYhmSC2yGpDZt/SSVpNT+Nuk9s+5Zq6iQ7qF5jyTz3keui/ySqsMAhXt/Xpq3V1Nqhx
	 4yqUVLwfbmWDjOvHn+o2d7EjHg+YRSkSd9/fluO9Q0kTJTHDCYxDcYMCykNIfrow5tmRR
	 yHwjsUgADVT0hOrtAyo4kCvW44t09yqcNQW9Kx6cxZ9wTsHM44Tzq85hHZoaQNVWnXtyW
	 zoEjtycnxsy/lZ+ErRQUkvkkS7DMABiKGZjldVSLYsX9WzTjqIH3d6HJRNQI7fepSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UjNESXXe;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CB2606A323
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 15:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CB2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UjNESXXe
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jfgt52PnXz1XMfrb;
	Wed,  2 Dec 2026 15:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796223626; x=1798815627; bh=yMnZ6ApNTe6dW37HQCcDmIaV
	JfXq9v5sF/lDdhj5Qcc=; b=UjNESXXe6q7OlCUPxh3mpqFGViUzX7mKBpr+BnZS
	hrumAxVUVfMVdwHNLwwSuLxiEkbrvoarRMDZU5UG7tnj1jnHfHZ31u07V4yp5esh
	nzJTL1LP8+eov/VwUENEKTRXEFk1g/OhCI2AxLGGxrRJ80djRq6vfqlLqzwM5/xm
	4cquJ3iXaBEd055Ui3CjivVdCKhbPILcEf6UghotGzBcNePgmuwmgdGTpH6MrPfw
	4INu95E7jJaTiQjglq7qGcd22u2I2883+YOuKSTov91/FzigbGKdlbaxGf10row0
	DDEaYmKlR634RTucCyP2LlsFQhSQMD4sk8/INfeZ3DymMw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id sF3AquWae7cC; Wed,  2 Dec 2026 15:00:26 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jfgt216gYz1XMYJX;
	Wed,  2 Dec 2026 15:00:26 +0000 (UTC)
Message-ID: <5003532b-3a03-49ef-b867-5924591afdb6@acm.org>
Date: Wed, 2 Dec 2026 07:00:24 -0800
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
Subject: Re: [PATCH 1/2] scsi: core: Clear cmd->flags of requests failed in
 scsi_queue_rq()
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
 Alan Stern <stern@rowland.harvard.edu>, linux-scsi@vger.kernel.org
References: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
 <20261202140713.1614683-2-vladimir.zapolskiy@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261202140713.1614683-2-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 6:07 AM, Vladimir Zapolskiy wrote:
> blk-mq completes a request that scsi_queue_rq() failed without calling
> scsi_end_request(), so cmd->flags is not cleared. The next user of the
> request inherits SCMD_PRESERVED_FLAGS, including SCMD_FAIL_IF_RECOVERING.
> 
> With a tag set shared by several LUNs, that user can be a file system
> request, which is then failed with BLK_STS_OFFLINE instead of being
> requeued while the host is in recovery. Clear cmd->flags in both error
> paths, as scsi_end_request() does.
> 
> Fixes: 310bcaef6d7e ("scsi: core: Support failing requests while recovering")
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> ---
>   drivers/scsi/scsi_lib.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
> index 1a4781e461ac..0f6f06c8a897 100644
> --- a/drivers/scsi/scsi_lib.c
> +++ b/drivers/scsi/scsi_lib.c
> @@ -1983,6 +1983,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
>   		cmd->result = DID_BUS_BUSY << 16;
>   		if (req->rq_flags & RQF_DONTPREP)
>   			scsi_mq_uninit_cmd(cmd);
> +		cmd->flags = 0;
>   		break;
>   	default:
>   		if (unlikely(!scsi_device_online(sdev)))
> @@ -1996,6 +1997,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
>   		 */
>   		if (req->rq_flags & RQF_DONTPREP)
>   			scsi_mq_uninit_cmd(cmd);
> +		cmd->flags = 0;
>   		scsi_run_queue_async(sdev);
>   		break;
>   	}

Please help with reviewing 
https://lore.kernel.org/linux-scsi/20261130075402.113855-1-john.garry@linux.dev/ 
since I
think the above patch duplicates an earlier effort.

Thanks,

Bart.
