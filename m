Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226605;
	b=SQbAruDqk4jcX/v666oClg7+GlgeKiseIJPaF3/u7k+YRX7CHmLXylrldjs4PkJNHthe
	 0v2oatp5KbbAnOTgE2A2rxLsD3eRLckkc75NwqxuWxaPlm787DM54dbG3ALUWtd87xBsf
	 zqihOUrRRhH90SR0h6oRMYTL96rjHVROOqCYsx0v85seqcjjFVBKVodYhV0zPVDJi+R2C
	 8n6h9zkzJm5zcvmN1az8TTqTYoa0hZiV0ONtIwvLwye51T5o3F6SB0Xeywscc/NmYoRIw
	 FutCWOfnGB+l8PuNOySFtI1PzqwBZuVu/6r7krAxtJixN50k79yjDyBVDVaHmH6cEtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kYKB0saO9JHwhfSfQVJETtRxycbBeGHyDVQrNtnhLwQ=;
	b=nXGeqLxuMOaL7+pjRA4EndNR40Ef3vlWY7ic1oA8sibO26cvzFWWHzcuYhAsLLFP2HJl
	 2f/NsqygYJ83o3ZoPMheokQAfm1YvS/DFyIh/kSxH+Tj0vvP1cf4hnDcxXnge/DzG+F+o
	 oMHubU4UufL4544fB88MnMArlEXdsURFUhBNsyg2a05BEcHZgBpKJc+gPF8MjtRc3nVhO
	 Sb/vPHLH7Pp0yHiiHiDZbbG1B2mmg5oJ+zWCtkoccKor7YBbKAIuVEwzqRz71ilSVpOsg
	 CtFNBFzYBaKIOi0IfGlkZpjK+KYdrad6DXjr6Lw717LyqGKF4xDNpx9IIC84XMPutiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m4aRYXEY;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E1B606A323
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 15:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E1B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m4aRYXEY
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c00c727a21so1161120e87.1
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 07:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796226603; x=1796831403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kYKB0saO9JHwhfSfQVJETtRxycbBeGHyDVQrNtnhLwQ=;
        b=m4aRYXEYGgVog5Yvn92vuW1cg/A/Y+9G/jBCZlLj/qMciYTtz4gFH6eM9aPhwUJ2t+
         2ttpbstdBHuRJVAdxcl8pLRloqk/rCcZMcqNmR5VrBr89NbegmcQF0oDmsSKKchgCl6C
         KhpHhG6C3hmKbeK+ypqXV4eY+4LfXGroc4AthlSH6M1NQ2wctLNE7h9gN92uuz9efAIV
         ZLpFr/XOj+9LR8QStKaUiSWJzKImdO02vohSWBgGSFCgn90R0HovLhlAlfy/s0C9/WPZ
         H3w9X+ux/8aDl5GJF8ZcgymOM2JeLMoiYPxAHtAl24v8K1drO6wh3Pi9cDTXZIk7QzJc
         3REw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226603; x=1796831403;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYKB0saO9JHwhfSfQVJETtRxycbBeGHyDVQrNtnhLwQ=;
        b=nAvwBvEV3t+HTvH7456UJVFLX/pxdrS+u2zVPT7/397Mr0fqDpWcWoGkVtNbhY4KPP
         nufma1gOzSPY/dMA0oGyCcUcqrzMVy0NIqYCk+s+uosHAfPb4Bfcc+eq1hBTayQdF1qp
         7y/Li9yEol6zoHd2FB4K8MN0NzLp/65tFDZB4sK/rilvEo2cY7bs4srQeDmuRqtw7IHd
         N7IO3k+7SMkCArnnQGuWolOiYa1AX/jf7FUMyoeMoK9Amo3vQcU3Gb2Q864TXO4Fbo2y
         okzIdqUsbznBuEdS2PuGfyTTjfnccBEf2tkEFh58clE+oBiKwvrO8r/Z61GAGHJgaV5O
         GLQQ==
X-Forwarded-Encrypted: i=1; AL+hErGdJu1pywaYL3bazNzK16U2KlRIki5koTHqhr4s0HZ4nti0tjofoEv7FZBVrMzUAcQChxmWv3gqv/hl@vger.kernel.org
X-Gm-Message-State: APuU4Z82g8uWrIDyMtXqCIk4dIJwhP35u895Qi+dLYkmOCmdpFDT1RSl
	NVICLBKneI5erI2XK8WupRpf+l+MpvgqN9P4NqK3A8KEHmNb//0p2gerb3wpd/xX0Io=
X-Gm-Gg: AZFdTZceSUfPL2iiuwXAjY7MSIR99ux4OqYmApXoVF2MyO3FkTdV1l9VMGEDhqhJLvX
	4p+qVNMtBcB7vc4uXGB7POrW3Prd9Ni6TBMoBFizfud1iZ9WKvMtHdYmVZtX7vppMhV9YHuPOza
	ZQTiZoZ1gFrNBAode7fYD2Al6m1OwY/ON+Sw3JdWz4DarzhS0vMgtg7BxgG71UyOAOImR4fSf9i
	368Eo6TswNHtCSd6j5tbPKVOyCweFG+9JpXduIhF+DA5rFkMZpIsPgKDSXuFwpFV4fFVkq/o93K
	siR+y5VMGerq9dZv4AYOwj6Ym3QS35lyFDLVGalOHNdAw0uvTMgGhzGGK02Sy3iaMuZi9Z2jdGo
	b4i3p1nJK2PwQqx5D8M/1fLtKMQVibYI6vnehoV2tffHjt7U812SB4DIegzD2c3fqtoZ6GWlpuV
	J/CcZ5ABDr+tQIMXe1r3sg7Dos8DXU3eK2ithaI0Sv08lYGU4pqpNjemiK/aVSzJ5NXqyQRYBGC
	h/u26hzG7PJpwQGsm9nW/fk4vrPXH1uahMdTBaAvk7YHjBPadvuP2ILpIWF15Gh+GQw+XxGTHhE
	bYApbdkiKnrsvIkgkxOkJEiDrX8GTPoQ5L/VrrMeGq5Es2Ykg6lnVdEkG8YsF63c0F0lebj7GOP
	FTjFSAg==
X-Received: by 2002:a05:6512:85c5:20b0:5c3:2506:4c1 with SMTP id 2adb3069b0e04-5c32506083fmr6098098e87.4.1796226602792;
        Wed, 02 Dec 2026 07:50:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b48d799sm797427e87.14.2026.12.02.07.50.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:50:02 -0800 (PST)
Message-ID: <d65079e3-882f-45c6-b856-d2bdd2ae9740@linaro.org>
Date: Wed, 2 Dec 2026 17:50:01 +0200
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
To: Bart Van Assche <bvanassche@acm.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
 Alan Stern <stern@rowland.harvard.edu>, linux-scsi@vger.kernel.org
References: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
 <20261202140713.1614683-2-vladimir.zapolskiy@linaro.org>
 <5003532b-3a03-49ef-b867-5924591afdb6@acm.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <5003532b-3a03-49ef-b867-5924591afdb6@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bart.

On 12/2/26 17:00, Bart Van Assche wrote:
> On 12/2/26 6:07 AM, Vladimir Zapolskiy wrote:
>> blk-mq completes a request that scsi_queue_rq() failed without calling
>> scsi_end_request(), so cmd->flags is not cleared. The next user of the
>> request inherits SCMD_PRESERVED_FLAGS, including SCMD_FAIL_IF_RECOVERING.
>>
>> With a tag set shared by several LUNs, that user can be a file system
>> request, which is then failed with BLK_STS_OFFLINE instead of being
>> requeued while the host is in recovery. Clear cmd->flags in both error
>> paths, as scsi_end_request() does.
>>
>> Fixes: 310bcaef6d7e ("scsi: core: Support failing requests while recovering")
>> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> ---
>>    drivers/scsi/scsi_lib.c | 2 ++
>>    1 file changed, 2 insertions(+)
>>
>> diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
>> index 1a4781e461ac..0f6f06c8a897 100644
>> --- a/drivers/scsi/scsi_lib.c
>> +++ b/drivers/scsi/scsi_lib.c
>> @@ -1983,6 +1983,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
>>    		cmd->result = DID_BUS_BUSY << 16;
>>    		if (req->rq_flags & RQF_DONTPREP)
>>    			scsi_mq_uninit_cmd(cmd);
>> +		cmd->flags = 0;
>>    		break;
>>    	default:
>>    		if (unlikely(!scsi_device_online(sdev)))
>> @@ -1996,6 +1997,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
>>    		 */
>>    		if (req->rq_flags & RQF_DONTPREP)
>>    			scsi_mq_uninit_cmd(cmd);
>> +		cmd->flags = 0;
>>    		scsi_run_queue_async(sdev);
>>    		break;
>>    	}
> 
> Please help with reviewing
> https://lore.kernel.org/linux-scsi/20261130075402.113855-1-john.garry@linux.dev/
> since I
> think the above patch duplicates an earlier effort.
> 

Many thanks for pointing it out, I've provided my tags, and this change
should be dropped from the series as the superseded one.

-- 
Best wishes,
Vladimir
