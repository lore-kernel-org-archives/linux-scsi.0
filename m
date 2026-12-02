Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226174;
	b=Z+Qv05yAdlizcGrYC1YI6LgrZylbUXrrtGnF0Up8f1sdoehCj+cC7eGisR4Bhm2/RfUh
	 iHCcgPLLJqzvRByl1a/IcS5g55OmRk/pq7JPI2AcceQ24gxmur9Dxpxib3fLUC6PM38hN
	 zYfNmCs9klwGeQkQyNoJw04libwZB7ZiyikppEwZFCoXRyG3uuFAodnL9KGrm7KPbncIi
	 9JVq4qgaf/nEF0Fpwij1a0MIJ14kSclEzl/GZnj9RIyPJtzt+Bttn7vLLpes6+TrZog9p
	 SK7rZEFNJX9pT3X85Cq+EIbby06DubIoj/XzOmU+Xa4T8Wj2biQyAiKbytUoCU2hCEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eg1H3GkEBtflM363nV04vmcE9ccrM2CzFXrJtVbreco=;
	b=KcwT15KoKY+NTwmHyCH27nckuBYG+Z3129aZWZfwuvejamxnPKhAbM1MEQpzx8EW8UzU
	 lgZAB6cBEgSdYX6ZVRcAs4IkAcO9Vskk64YyQKSQPi9T14j/O+O6l2bUKOKLu3D0JG7Dz
	 y/TK+Xlk6Tqf8f4g/LSU6coooIMU6lXIbFvu9aMefX4yEFO6WZv/6xSbkSg6T7nJtcgr7
	 fDHfCbI/i3gI7ncsZRQRFrbDU7iI6190AIcMlfRy/IgeMHT1/AFB8G+lwDTarYWRjmlSy
	 oKZyLA4Ep9Sne/nO+0XeNV0kogdXm0hadwh7gPpnok3dUMgdSuYUalfmdQh2/XupnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CF9E0VQt;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2856C606A334
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 15:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2856C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CF9E0VQt
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so11012691fa.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 07:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796226172; x=1796830972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eg1H3GkEBtflM363nV04vmcE9ccrM2CzFXrJtVbreco=;
        b=CF9E0VQtuvblmWhdqk/mYCKeXffZtI+byzWsO8S16bkN++/ZLqQGUCktwDl4OiCGSB
         iopov+axkWtd9bPvLqwWE+cyURqe+pRE53Ff53RCfOmvepnA/FbIOm4OPJ1CGOoh1GGh
         ifPME5HiWFfgt6O9Y0gTa+/jRM2t4JZOh7jhq8H12FMqY/HrLvLZGbWKHGx3kViFz9ld
         Yavd1WBAJXCLDmpCmEYHVjXpKTi7WxbY8IUq6/Kit4kLGFEoNTMEFJ+Jam8Onqnlx9eP
         Dwv3Tt+HqKFomQHLBYIepsSAO6AOqaVhvMCcMu8uJN2CDAu2OnU86cy16T38d6V5t3nO
         Vv9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226172; x=1796830972;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg1H3GkEBtflM363nV04vmcE9ccrM2CzFXrJtVbreco=;
        b=LJdd9hhYkFPQxGuzZHhJE64e3PGpJGYKjnr3I6SYVCbaxTzQUThwhlmw5iWeqAdg3F
         dPehaX5ZjA0RPj2UI4WCuK6DPtOAD2tirrQVRtHEa06eWD5jZ7bQgOGLFMvHaiojPXaH
         hwibRIrX0cbSNyMefGZyIeZsQ989hdrmZQ68q8Bb9dmPpP4eU7SFqMS9cFb1B+CSWGxJ
         0BHV+sqJvScD2JkXnWtZhDpUWPvv7KZ8r3gL4XAhQ4GtUPVkLsmHTez8jxOiQY3lR+i3
         NnWs0ErGVrGlv/vgKIFw+aivfjJyqKjpqxP+mhkTEHBaxEJV0UWqzvTgIapEfvnaqmSY
         5aZQ==
X-Gm-Message-State: APuU4Z9P4VlfTCXk5iYqgn3KWesnp/A9/8pSXnevOQzIQ7CNp86GcyfO
	yrR4nU9yxOePwslg/M08Cy8+hvJce9cUjaZ4/wN3A1fHeMMHTIkceV+wtpJTlb7bFXDokK3g2qD
	+MvOIBds=
X-Gm-Gg: AZFdTZfgfhWdXo/vpTRVyhZ8YzP9fYOA8WAN2VO2OoNeKepYkm6K1RAKZHnuKQ40omM
	aGuP18wfcyQL/0Uvt+1f8CWMzPELnI418NVbiCsN2CBXELU4WPUwWFpUlGn9oCLQkT1KPANyVCn
	9d4kh4K+m2tGL7KW6E4/qO2nw9Zk3ildZqXxVPSD3C6KrUA1XUgFlkjvl3O7GkEw5EYfjAw7woq
	9NI8iKpOENaTRJNH4aNzmlS0G5gjrEa8E40/hUcfsX4vTIR8JFeFYvGVrD4iA633a3XTt/dEDcZ
	RjkZ4dLyEkpwIgP0oZhUY/Gm2o3CrmGbopXhOmLOwhH0rsarWDosVCoLwjGAB5vz6uVDhsWpH02
	g2U+IDLAD0+ozYNxAEZ0AGjPcSNZopP+rnr+DEtyu/DGIajmexAPXBFk3g3qi1sGSBjR0SSrAhO
	J4A60HPxLbeSvr1HlW4cnDKyvlH353w2bMHxbdWNqqMffthWFJSmJ21m5Eg5fYwxPmtIY61GRGc
	a0ybtUGneTKdIfVNEhUaYaxzJdsHfwCqyjLXDPuoWMDpOG0bk4Xpu+mBYbzkMHOjwLZhepuqipc
	MJ8PZHI9eKjGLf40XGzkoLvaGS2JB6hcKVUZYx9wIw2eiT/cq04d26ce8fU8TzLGbueAUpxdafK
	7PDOjAA==
X-Received: by 2002:a05:6512:304a:b0:5c1:57b9:90d3 with SMTP id 2adb3069b0e04-5c1bc6d29ffmr14201863e87.1.1796226172357;
        Wed, 02 Dec 2026 07:42:52 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff98c6sm10143364e87.25.2026.12.02.07.42.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:42:52 -0800 (PST)
Message-ID: <df172aa2-a414-4648-8ffd-bb3dbc63bf5c@linaro.org>
Date: Wed, 2 Dec 2026 17:42:12 +0200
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
Subject: Re: [PATCH v4] scsi: core: Clear cmd->flags for terminal queuing
 error
To: John Garry <john.garry@linux.dev>, Bart Van Assche <bvanassche@acm.org>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, stable@vger.kernel.org
References: <20261130075402.113855-1-john.garry@linux.dev>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261130075402.113855-1-john.garry@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 09:54, John Garry wrote:
> If a request can't be queued in scsi_queue_rq(), then we error out with
> a blk_status_t code. Such a scenario may be the scsi_device has its
> transport offline.
> 
> For BLK_STS_RESOURCE or BLK_STS_DEV_RESOURCE, the request may be requeued
> in the block layer. For other errors, the block layer ends the request and
> so we won't see it again (until recycled).
> 
> Normally when a request completes scmd->flags is cleared in
> scsi_end_request().
> 
> However for the error scenario mentioned above, scsi_end_request() is
> not called and so scmd->flags is not cleared. As such, when the request
> is recycled we see the old value in scmd->flags.
> 
> Fix this issue by clearing scmd->flags in the error scenario mentioned by
> calling scsi_cleanup_rq().
> 

It's even a better fix than my change sent earlier today:

* https://lore.kernel.org/linux-scsi/20261202140713.1614683-2-vladimir.zapolskiy@linaro.org

> Fixes: 54bebe46871d ("scsi: core: Clear flags for scsi_cmnd that did not complete")
> Cc: stable@vger.kernel.org # v6.1+

The only discrepancy I see is the mismatch between v6.1+ and commit
54bebe46871d, which landed into v6.2.

I've also noticed that there was a relevant discussion about it at
v2/v3 times, anyway it might be better to specify commit 4abafdc4360d
("block: remove the initialize_rq_fn blk_mq_ops method") from v5.16.

> Signed-off-by: John Garry <john.garry@linux.dev>

Tested-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
