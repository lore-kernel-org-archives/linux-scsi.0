Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524300;
	b=nnhYHOCUHR5pC6KMpWlJAWJ1OxMpyxAH4kZH9goaUk+m4M8NvVPnmDTwW/dVgVsXzgja
	 ftD5mrD9p2s2J0K5pLXn6l0ct99KNWc8TzOP8cM/TvYpbcGy+d6mnDH8Soq4MFev9hG9W
	 d4n1FXlLCWMkEYsEOtvqvYF69E/dP6GvcTY2mehFnqexg0Fk0YhoS7aq1z4BJcOTJSpHp
	 OLnyOGTFvzipjpNCMne8FSdQBBnDyAKt1LN7d4zWS8bZKwZgGWpRse23wLEcNl0MMq/lc
	 KNJKVi83+HBZt7RH4o3QiccKANL+agI1UnnyM5rwzuUbP3Ooyy4OjkeC4NYSB0nj47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4DFGKt2d5vS+UHSlEgFoi1fL/hyP0EGQ1LmrHMDDW2s=;
	b=2boMNRn3Y1n0kC8HPvYn5jIOKMOO3b6mnFHAQcBGQzx8+nVSBVMCHemLwYkejqwLX1/E
	 dBoqAyFNh+/4z0H0LOkNvPt1auc+XaSX4OPlZeUSg8bbKhagS0F5RnvhKc+ahanKdyc8e
	 RipQwiS9Ig7Zupn1TgryEczZHxzhDdL1gsECP9G5oDwSu+nVacvJkDtxR/CHis4RPuJCV
	 ykDewmpkokZEgHPTWK1SCjvkKaKeSWeUCw/gk2CVvdxle9wJZ9KK5L+kWBu9qhgRPQ/N/
	 RUVBKlOB5GQzQb3V31oPrCb2B5xRmu0FTlmch9zuGmhpLyqfUEee/F7MC4TgfLBrIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ERNCdVzj;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2EA606A31D;
	Thu, 17 Dec 2026 16:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ERNCdVzj
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqwtz1Pb9zlfq9x;
	Thu, 17 Dec 2026 16:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797524293; x=1800116294; bh=4DFGKt2d5vS+UHSlEgFoi1fL
	/hyP0EGQ1LmrHMDDW2s=; b=ERNCdVzjCA7KSB/ezWje6lPvQGyd5rcKACmYeLi9
	CtSkCCfqPFO1ZPhAaEgyLM6j2kM6akcloIor6i/Vj804aAUpBqGxme7QwWDvlzV9
	JIXTYRW0OQIBoPOpFmJVJAnaOuxUKRI2U3TPfxpmZ/6S0OjcabbZ+3SdWfJ34CBO
	I+6OMw6I9JzCvFYY0iFHy5FGdmNcVsGPHfqog/6tRc5U7VJxrVMEGbAatzUr/OnN
	/hLXO3VVs1uU/KYmuBW5Ha6N6jOirDX/SebF4pb1VZf3RVHXeXPJEJiuUEXGY5gU
	F1XISydtDLMk5RazsXk+uLdkqsBIoTcabNWJ3gKeuGAXiw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id iOJa7I-1Gp7z; Thu, 17 Dec 2026 16:18:13 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:1926:44f4:594:6e36] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqwtr6FxTzlfdfg;
	Thu, 17 Dec 2026 16:18:12 +0000 (UTC)
Message-ID: <4892fd2d-f7bc-4e07-9144-62dd027ba6fd@acm.org>
Date: Thu, 17 Dec 2026 08:18:12 -0800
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
Subject: Re: [PATCH 4/5] scsi: ufs: core: Fix clock gating suspend hold
 accounting
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>,
 Randall Huang <huangrandall@google.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, stable@vger.kernel.org,
 Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>,
 John Garry <john.garry@linux.dev>, Hyeoncheol Jeong
 <hyenc.jeong@samsung.com>, Brian Norris <briannorris@chromium.org>,
 open list <linux-kernel@vger.kernel.org>
References: <cover.1797408126.git.powenkao@google.com>
 <e689d3854ffcda0c2cb4bf905ef707d73a69ce05.1797408126.git.powenkao@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <e689d3854ffcda0c2cb4bf905ef707d73a69ce05.1797408126.git.powenkao@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:47 AM, Brian Kao wrote:
 > Two bugs break clk_gating.is_suspended and active_reqs accounting:

Please split this into two patches (one change per patch):
1. Drop the obsolete unlocked clk_gating.is_suspended toggle from
    ufshcd_ungate_work().
2. Add ufshcd_clk_gating_suspend() and ufshcd_clk_gating_resume() to
    keep active_reqs balanced across PM failures and recovery.

Also, in the second patch, please mention the runtime dependency on
patch 3: removing `hba->clk_gating.is_suspended = true` from the start
of __ufshcd_wl_suspend() relies on patch 3's early return in
ufshcd_hold() so that a vops_suspend(POST_CHANGE) callback calling
ufshcd_hold() while the link is in hibern8 does not spin forever (the
case fixed by commit 93b6c5db0602 ("scsi: ufs: Fix possible infinite
loop in ufshcd_hold")).

 > +static void ufshcd_clk_gating_suspend(struct ufs_hba *hba)
 > +{
 > +	if (!ufshcd_is_clkgating_allowed(hba) ||
 > +	    !hba->clk_gating.is_initialized)
 > +		return;
 > +
 > +	guard(spinlock_irqsave)(&hba->clk_gating.lock);
 > +	if (hba->clk_gating.is_suspended)
 > +		return;
 > +	hba->clk_gating.is_suspended = true;
 > +	hba->clk_gating.active_reqs++;
 > +}

Please add a brief comment (and optionally
WARN_ON_ONCE(!hba->clk_gating.active_reqs)) noting that the caller must
already hold a ufshcd_hold() reference, since this increments
active_reqs without ungating clocks.

 >  			hba->dev_info.b_rpm_dev_flush_capable = false;
 >  			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
 >  		}
 > +		ufshcd_clk_gating_resume(hba);
 >  	}

This inherits the same lockless !pm_runtime_status_suspended() race as
patch 1: before patch 5 disables W-LUN runtime PM, if a concurrent
__ufshcd_wl_resume() is in RPM_RESUMING after hba->dev is activated,
ufshcd_recover_pm_error() clears is_suspended and drops the suspend hold
while the W-LUN is still resuming. If that resume fails, is_suspended is
left false with the W-LUN still RPM_SUSPENDED; if EH drops its own hold
first, gate_work can even run underneath __ufshcd_wl_resume().

Note also that when patch 1 moves the b_rpm_dev_flush_capable cleanup
behind !pm_runtime_set_active(wlun_dev), ufshcd_clk_gating_resume() must
still run after a failed system resume where hba->is_sys_suspended was
true while the W-LUN stayed RPM_ACTIVE (so pm_runtime_set_active() did
not run), while staying skipped if the W-LUN remains RPM_SUSPENDED.
Saving `was_sys_suspended = hba->is_sys_suspended` before clearing it
and calling ufshcd_clk_gating_resume() when either
pm_runtime_set_active(wlun_dev) succeeded or (was_sys_suspended &&
wlun_is_active) -- checking wlun_dev->power.runtime_status == RPM_ACTIVE
under wlun_dev->power.lock, since pm_runtime_active() also returns true
when disable_depth > 0 -- handles both cases without matching
RPM_RESUMING.

Thanks,

Bart.
