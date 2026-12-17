Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509082;
	b=F8ZRWuYuen8dvtl9RkMFknTeS6bSBW+4y0mTRjDht96S7RO96IQnjMYeWcfgLIX/6l0A
	 Wyvm7yF06tXJoeUWRt24M3Q9SkEqcWcWjx/h0udRfaFuyfVtNDLRqkGzwmt2zPSZZKu+S
	 2GOkHwkEKMdoZCp6FjVOKGeUsce5pFkQraUp0jc300Ls/yJqcofR4xjOs9ntWV2NKIbza
	 5ZbAgzYbzwO+PkuxWnNMmq0mV6e4i9KBp0thLXz+XT7H/r+JgRNuPoPTN9vRc2Zi5zIhb
	 gbsB0mqRnZIcJdMBaiFiSyd7Sa34U6qUekzBOajM5fIvEoSzMilrXxfnNqadphVdf2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
	b=GcdoT0vhR8Q47CcMCGc7+CQfhwwzwugR+m5iyFQIprt3P5DaVk6DvUDIGvEDiDx+qUzM
	 29taFv3bpEwWAAEgidt7Rio9IdNsafl4pB3oKHd8JtNknCF7jILY1WykHjLSDwH93gd7s
	 tqfHSfrp5DM04PMNIgrfcK8SL1aD3inqtLemWwYihgt19GLd/caroOCrGkRtWF9m4reS3
	 W3q2+L4fP78OYLewoyArxRAZUzndz8eyNmFC1W4yggweqUMImsbAMKwhkAKtRW8YpnAZI
	 D2sB6wII6P3M38z1ocPuYnaQr3OxfxeoKdZ6l6N+P5YQHJKjjH8RZOPAi+Fo7MSWNWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ubg0lVJ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F577606A32C
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 12:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F577606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ubg0lVJ1
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1c9so12149a12.0
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 04:04:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797509081; cv=none;
        d=google.com; s=arc-20260327;
        b=GsC29/rnWGXuGZ6blGM43taWTxbL4wB2/oaI1ZaAeMlAo7MlqrdehE2FEmdWXNUuTZ
         f2o6F46mfsaEUIHICQxaLUdK/YeTkKDVC/B6570c5OAukkQzApKUwFhM3EYSBBwOUXdv
         Y015UkX6AtPyjcDOUE+eihc6XRQk09Vq3rc/tTGgcThFtJ82YDDppEljaVfVsvaaHmfz
         6g5cmBaNqlluMz5qhRoMcHZLLxozegq98H6nuzPDMp8Kj7/WD8LfYS/eD5FKHizkYo2p
         gbjgxn14x2y9Wf2giQSmZ7XRB2Yhtc9GSdCXA2eBvRSrB89ShFy4IVMYUmLhoIwv9rUy
         lY8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=lejANPgDt6AaXn8OeWLeyHs4TLNJrEbugOCBttd0TyEGu5ZNkUuyAACGxnj4ddM8WC
         xZ0OcSSWekyTxNtKQYMS9U5uK6pKQ23rCU752rANtXbGoS2Y8gzlM/e5oZR7C+D+snCd
         xwXq/CaTlSdZ+eB6LdSqDQlajIhdWiVqmQrsX/+chxhiVUEg0PA9qC4nLVR3NB33UN8V
         203cmCgBhgTxvafAlfYBNpBYl9vFI58Yeqk9hQ2QKcSUU9nmTraI6EweSHgLxm4Vrh4j
         iXJzMv7H6Ih8+I+FjnvROUGoP9Vc+06sFbqPC5lZNAV6rdOow8MXv8vS9PYloFqM/ECH
         +EOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797509081; x=1798113881; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
        b=Ubg0lVJ1FvRkw2wUi5hh27gV2hbNB7YV+k6hr1Pfh1mqAiPhoJkB2WScX461dY3JWr
         8ishctGkpTmKylJct78vLWo4XRV9dmfE9iHSvMFbhjb1T11c87K7g0O6VfIVwlSxljUZ
         pqHESP8R+BBtPSeIEhVh6xGbHWnI0ntKeObkdFESj0++oJ2iBY30+E/u6i4Hzo4RLfUJ
         Pm45pUTnA1sPfeE98rUYioIuIPGSsORwy8ewUJ8WsSjKkvorlsBuLpW8KgN/ESe7vhKk
         Kp8LsaHC08T70JNSya4Sy8TLtCvhr5x+FvR3ToreER8I8SMeIcaw3lWMWc2S9aURVNhZ
         bjtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509081; x=1798113881;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
        b=kTEUmIme47/ylB5kFyZMiZ1d8KIHr+W6DSSX92IpJ5FIiUSCWjpT/i3OAAFTyiDPhd
         bcLLgC4R1VGPcRlXw1gpC9MRuLw5cfmmgg1+6gbxGVu3HopzV3KOT+lkOWxSKv+jLuwb
         Lzue5KRjIyg6cFtLsWfVbTUu5+Rqca2si6D/6/9fC1beWPbHsyw1tZH4Y/Asm5EjtI/0
         MGGtMEDMDBfmBsdZ5r792VcDcL0YGVpfCdQlvwogmPDhg51M0zEKvnFCLcFqWQbV1Ihr
         RWSpMXwzrtACaQKcV+agks+gUvQZEW/V4+qQYH9c80cH7u9RtEhsMvuC0RSYOk79iOmd
         jVCg==
X-Gm-Message-State: AB4q+uGwcWNQsmzR/g+KYvNbM4G7sAdG4e8HsJ4Z84PubHFGDJRw3dAj
	51rWACPoxO5G8riuu85e/Phm1ADrWjx1fwrM3Xf778SzCDS0UOmOYIQGQBugi/pJzmqDvk6KiHs
	cv61xALdIMaTiB6PZKlnginzXB9naWOt1k7lcJFzN8HlsBPau4GfGBzOP
X-Gm-Gg: AZFdTZfyOOFZ24hCZR1le4aFp8/NsuhtaJAEwRC0NYmlu08bSRBJetasGJ5HCST+36/
	sCp01R5kx9y1dZo4bfb5GfXrZz+bCcb9cr3UuDh0Xwp3JXPkFj4d/kTwIUFEwAGfwbNVXrAc8vt
	aY+UGB6tDu+t0iOAmAPlR/v4qVgh/+5RezNHYTBpduL+h4rwD0J4QxKZiSS4VUAIfoKloFaybU1
	P5JMj+5NuT052H53VFQPa15uU5gJ+J/NSw8w2XQpjPa22E8KTDnrL9MkJK6HXkMwPQg3W07i6dj
	pBim+rlqE4JnxYspd7lMRPPwvwVLV/9SzKj2wg1rKCS1fRLB6KxaowcEDDYn96aqKAkuJjNdPR2
	YnCUcOL+rdF8Ufd/Z23pfJnrMq1hFXdz+40naRZAUai3dxl4W865ObrDG
X-Received: by 2002:aa7:ccc2:0:b0:6b5:70a4:c77c with SMTP id
 4fb4d7f45d1cf-6cac52db4f5mr62795a12.11.1797509080075; Thu, 17 Dec 2026
 04:04:40 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com> <ab594db50c69d7c66cda68d35c026b8c289bac6a.1797408126.git.powenkao@google.com>
 <sashiko-outbox-274868@kernel.org>
In-Reply-To: <sashiko-outbox-274868@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Thu, 17 Dec 2026 20:04:27 +0800
X-Gm-Features: Aa3M54oSXlLPMzsXoGkCrUVILyPNph9S5JCFUq6szg7xNJSrE3_L9kydQ1i9B5A
Message-ID: <CA+=0d2bCWVwXNK3=5te-GZKcvWKrOTnm+fyKrhqqwsiJsF2bXQ@mail.gmail.com>
Subject: Re: [PATCH 5/5] scsi: ufs: core: Fix PM recovery after failed runtime resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 2026-12-17 at 17:11 +0800, sashiko-bot@kernel.org wrote:
> - [High] scsi: ufs: __ufshcd_wl_resume() misses UFSHCD_STATE_ERROR in
>   guard and EH

Agreed. UFSHCD_STATE_ERROR is meant to be terminal in ufshcd (just
like runtime_error before eef1d74bf88f), so we shouldn't keep retrying
resume in that state. Will include UFSHCD_STATE_ERROR in the guard in
v2. Dropping the single-shot inline ufshcd_link_recovery() on Hibern8
exit is a separate change planned for a follow-up series.

> - [High] scsi: ufs: W-LUN runtime resume retry underflows request_queue
>   pm_only

Commit 657d7c48b84f is already in v7.4-rc4 (Cc: stable # v7.3+), as
noted below ---; it just isn't in the base tree yet.

> - [Medium] scsi: ufs: host_sem vs device_lock AB-BA deadlock in
>   ufshcd_remove()

Agreed. Will stop taking host_sem in ufshcd_remove() in v2 to avoid
inverting the lock order with device_lock() during system resume.

> - [Low] scsi: ufs: unlocked plain read of ufshcd_state in
>   __ufshcd_wl_resume()

Can switch to READ_ONCE() in v2.

> - [Medium] scsi: ufs: shutting_down race in __ufshcd_wl_resume() causes
>   W-LUN UAF
> - [Medium] scsi: ufs: shutdown and remove do not flush eh_work before
>   W-LUN resume

Not cancelling eh_work before scsi_remove_host() is pre-existing, so I
plan to handle ufshcd_remove() cleanup in a separate patch. Flushing
eh_work before ufshcd_rpm_get_sync() only helps if a just-failed resume
recovers on the very next try, though I can add it if preferred.

> - [Medium] scsi: ufs: disabling W-LUN RPM in EH breaks
>   __ufshcd_suspend_prepare()

Agreed. If reset fails and leaves UFSHCD_STATE_ERROR, we shouldn't
return 0 with EH's resumed resources still active. In v2 I'll have
ufshcd_wl_system_suspend() release host_sem and return -EIO when
pm_runtime_suspended(dev) is true in UFSHCD_STATE_ERROR.

> - [Medium] scsi: ufs: ufshcd_recover_pm_error() bypasses genpd and host
>   runtime_resume

This is pre-existing: it matches what the runtime_error path did before
eef1d74bf88f (since c72e79c0ad2b), so I'm leaving it out of scope here.

I'll hold off on v2 until there's review feedback on the rest of the
series.
