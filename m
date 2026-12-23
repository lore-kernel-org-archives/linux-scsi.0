Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797989177;
	b=j37zB0WIOKJFf3KQajd03vr54MCHyKMOMV+qCFVruykPHNJeDZxYvr6KVdzJgwiNXZIg
	 vdDelFOu0SjsRjYMq96dZgVmbfr3E0FRGJDVNe/s3DmbSBIIh0nQlpmMfufDZYnULz3AT
	 TC8frgPmCp7E8jpNx7W+wr6VXmpCPWFYpkeVFuHOC5V6sTMrCiopkLrgt8JP81sDNSW9A
	 xpv+4cgqzzvsESv3mwO8Wc5Xi+N5/Qj8m5C57gEs4N9H0McNnGe+onwcUq+jmvYT9e6A7
	 XzDrNvQu0txLEKOQKnLMUq4kho2KOnCoh+8Pyl1pfpU2fdElOIrkUZV7iFJGEnUmMjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
	b=Atxjv7wTFRypd59+oNfltN+XOPMNehnzFGzXTsohEsbOPJHOOBDM78P5o0W50b//sJ1M
	 a9NIVX8zxSBmfoiNRhSEaJt9wP2OB1bYClt9euH4yhU1gW8TeazbMm4k++Xdgnldc5hk4
	 esE9rPUAf6+Hj9flV/Llrene9C/RRWGLHySKQK23aVFKAMPyhpU7TtEl3Ofy3cFmtdxqy
	 AsV0aHZ4t0/xJhjM/c2ztzteVkpDkD0vWdavckGI3ZJKxdJra9DkweF1T8G8LMneFlnC9
	 3/JSypJALlAvOSu8Z87uai1HuNyj3E48OTD8UwEKdYmfAoqnWYX7n/Djt9nMcpB5ehg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLQDleXN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A967606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 01:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A967606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLQDleXN
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6cf97531cb3so21800a12.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 17:26:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797989176; cv=none;
        d=google.com; s=arc-20260327;
        b=k62Uxakr7SGwd3XsXfTfjTnneujuJcgJfhyfhTU0iaDArVQBkSuZBYAGwEt8V+ksCu
         J+6sv5+vfaEDhkELbVBgMAoGGTvF5na1xAUHI4ERzTTooGM4tWkZzvF8BrIS5CnClNnz
         HKjnDIVjVl5vv8V0pZuuCCMfKr9A+OJfBFV7iZ2dsGWXpeNp+tJUjSsehLFWXHc1PZe4
         YrX+94B5RP4w6oTD2N0odaTfrmoP/W9SMRdPtbvyVgrtntn+7tuY4+oonT/ko1rpCLYe
         IRqewuAPbLAh3xGP/yP05ppiuNeV0eaFV49GIk9gTOkP+gsgk+FjN22aRwyiJauGVbRA
         X+Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=EEIUiujRQqupv66RPhLZcuWRmhYT9upufnPc0lr3WZR0ykbHT+aYFPy/XoQE2n+vXf
         Lfwl0Saq5D0OoiMBIgKlliMMmzaYxF6H7DRGKCorHIhSjHRUDaj6OjM3LSubT4fy6sL8
         1A7Jjw4wdLdX6rydx00PSS8PKhoCVGX4aKSwcQ3BE0cNrScKAQiA2XePEVQta0PLFCOb
         VAki4znz4r48mzKE9hwFem+IqmSFRdV1DYzRdiwOcPMX+W5ZHYOpSt4wr7mqCJAVsINN
         d3gAw9hWVh+gCIkO53z+AWw98e1x6tth5RF+zRWLwCN/UlVjiU/Snz15+sKizrNFtcE/
         OBUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797989176; x=1798593976; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
        b=bLQDleXNRSHaUWoDEjM4CQA1czgCFp1+B54+AdLdV0VWBUigMoBAKFO7frSrEFmtZB
         JhKS4uLnoaP6gP6RqJYrtuuziapyt/hPDEo9faRydcSyT9L3ZxcE1kk0yLBtGgvcaOzq
         sedXhxj+nA1+7IoErnHug332G4h9YpjjPGGIhwr4deMhyEmb9w4y7b/91kyNP9YQTNb5
         te7G7/TvdZDXOXsvPCiXZl0kb+6dpC6sToADr7x69V/Gu5mRe3JTh695AcfDPCdHdv/o
         CB5w4GqqEr8esAT0+NDoFTiQHyO9pms7JlHruTULJ34bfCVDC8kwpHAjbcHfZNf7ahl6
         yKXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989176; x=1798593976;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
        b=A4TG8gngmDw5GmGA1wYowksM/58pkbwwXGXdIZIylnOLex+FjS4v8bU6Egt2a92+QS
         0Sgj2QrCp5R8g08HKvAKjb5hr5j0HBYMdZ7jQYrTX2jz4nGhKyIqvIyBJdThLwp/QDA5
         tCwRXFmOeAqB1XCm6tRNXJ6ruma0dJcUrSSGBt2+75fuRSmBD60yqMH/o/EMtRatHa2N
         9RQspsCU5gnyxRor32YktnzVLfS0dSoyofCjbVBHTVDEZqi5UUIVdZek+j4kj2JGQYqq
         PCd/yET7hKtWr+CTCve+X0Qf7kdQAMvKkOAJMKomNk6XsfueKaJd1DE2lnhzN89bk1jY
         e4qg==
X-Gm-Message-State: AB4q+uF8H7Fcm67fzOwBmcRAIhkPNJdU78NXQUAyfGtRvFERdGpaXTaK
	h3SnCB+IKVWwdr7+KshpJvpK/LQuU5qqacxjNsM9fV6ZDadrKcQ9VZjpndud88tiysZNgv8n0Pc
	PQnaWd2p6xN/SRtFT53OWR+8oQmjwfliIV+/CRhFReipWJR/8wo60E5jI8Gw=
X-Gm-Gg: AZFdTZfbD9UozChlPQTTBw5LDpDZN5lphnFWC0s46d61pHqTGBADQ+N3CdE4g/Kpubl
	TixCV5RugYmlBAT8ElSRNWXTldSVOt+IPFWpgZr741rbaZ7p/jT1zJK2QCawnqEVr6wSup42kAG
	lfxzVMUr4hpXjXgsTQgnTHRe7Z21vf1od4lF+yKVCfkQdP0q7nAkIdB+2BkyOXU4zSu21fhGp+1
	PTbTj50iHnp6ts+G9/5oIkC9FUG16KF0OY/7LWU/K2J0yDjz/sSaN93rBvJPFiqAu1J3kf+d6iN
	cEHOeWio3PFJS0HrIXLvXOsBozubHzuG+rpg6xupKXroKliqFnT9cqRkaf+SKyZmZRudmLuDADF
	9I7fLSENyTwBWzGR41cYuiaCrXWRCTy0CBtqJiBeUrfik9O1ZePgXz1fB7A==
X-Received: by 2002:a05:6402:a583:10b0:6d1:b75e:5eb9 with SMTP id
 4fb4d7f45d1cf-6d2909d69cdmr83850a12.8.1797989175536; Tue, 22 Dec 2026
 17:26:15 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-7-powenkao@google.com>
 <sashiko-outbox-284296@kernel.org>
In-Reply-To: <sashiko-outbox-284296@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:26:04 +0800
X-Gm-Features: Aa3M54pWOxo_sU-Q2SD6mKhHTYeyJZiDcmFpADbCPYCZckGzLyFkN17XkSK-14A
Message-ID: <CA+=0d2bkWj-EjA-dDor=-DTr_9KQVANytnQz3sV61wp1+XxsjA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during ufshcd_remove()
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:45:44 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should fatal errors still transition hba->ufshcd_state to UFSHCD_STATE_ERROR
> when hba->shutting_down is set?
> [...]
> [Severity: Medium]
> What happens if eh_work is already running for a fatal error when
> ufshcd_remove() sets hba->shutting_down?

Pre-existing on ufshcd_wl_shutdown() (and ufshcd_remove() already frees
hba->tmf_queue before scsi_remove_host()); Patch 6 only exposes it in the
narrow window where eh_work is already mid-flight during ufshcd_remove().
Shutdown/teardown fatal-state preservation will be handled in the
follow-up series.

> [Severity: High]
> Can cancel_work_sync(&hba->eh_work) deadlock with system resume by
> transitively waiting on hba->host_sem?

Pre-existing issue; this patch does not worsen it. ufshcd_remove() already
calls ufshcd_hba_exit() -> destroy_workqueue(hba->eh_wq) under
device_lock(hba->dev), and avoiding host_sem directly keeps idle or
merely queued eh_work from deadlocking with system resume.
