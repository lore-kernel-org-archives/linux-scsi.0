Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797989223;
	b=CQk72UY/gUxGGetFW+SppN7mqN6g3HomAEXMIpP+4XKdfjwYRttdPoiCq/2mzKje8Ia6
	 P9Hk4kxr9GToQtFNCesAPH+O2wZigEgJdBm3OPX2S4LsydeAqerjvcgw6VAP8lEr2vEFH
	 dXFTjyd748ZxEmY61p2m7/QLGghWhJylcCoXW+t5tEYWWXZ2qK3FdkZau0gODPMDRhbhZ
	 E6WA0JuYR7u8ZiHAMmGTTU4K+CNQOpxRZCG0wtBGaFfFV9gsZeGrcMOQmC4MWwVnImWoO
	 9b0C6G/apSYPNh8r/Oxe/2vErm7ECaHTB+0ennYK5PBgrVNKCIVGYVYPEHQRdKeoGnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
	b=pieUvL/PEkrEp3X6koE0qW+T7FHhTlS77TlDn74yAd9uh74VyCfq4mdFQ5EGqjsz7IBR
	 EhORAYl8/KcJX5qfRz/9PeNiVzbNhP4lXS2Zc5A67U6iRVzAe/9jGJ5YitjSqU7/QGWWm
	 iXYqJwNCe5vtRiGpAPq0munCp735sWFncwAg/E/l0UpJXGqfjHPkdPIoL6Bla4fPUDLRg
	 diYpml4LIjjvrPcv4nPptVuLKddfAE/2eGhjXOf2qdk//Sj/igCPClQXD3v2F/ispLXsW
	 K7Gm+Xmae7tpNSmcc0/vPyjqXE569jpXbUtH4v3Uah/95Z845CZU7WcVdEpZXhnq/Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BT6l46YD;
	arc=fail smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A8F606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 01:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BT6l46YD
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1c9so22214a12.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 17:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797989222; cv=none;
        d=google.com; s=arc-20260327;
        b=Zt4OkzRlX38d/dIYvUKYABS3O6yMIdflqCVgxAC6HQjFBJLSV7Q9LJXSluc/KQg/aA
         jRklgzsFlgx4A+IMo2R0EvcurB9NPV9Uf8A/WvnvfNhIEAkABXm1kk7sidKrbEH6F6OP
         +IDa0ZT0tvG3y80mQWyOLLf9yX35CmZVx4TmY8pI/0/rA4luqq84uwtE3nqSVEeB/q30
         JP0JBCpoHOwrYMRGlvrMZ9NQkIz5N1izMG11DKrm8xLs5hQuyoHi+OWZ/OCZu9+qzAgk
         XL7A+GET9P6qwt0iM4EFJOa5FrAw8ivTUJ6KMqWZaww3MFL29J40ZXuRICi6FYj1Zz9W
         gLpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=cQp6L+pTKKvw71NcF/Y+tVd7gcYRgf+dmogqyKqmkD8yn0h2ijIBTULygibcC67U4b
         3bw6tYXF7My+WDnyuwvov8xOo2ewjIXQ3gSUiV1HYNX8YjvzUb1nJ/Yku6STPTiX+cJA
         8y5K0IZUYUbOd4OOnn38/YVLiHHVKuI5fl3GvhsatAgjMITxCyWrMq7vs/yfYBCCY3bw
         EOz5Z1O24RkMdhDv54bkyYn6XLsPYRGkwJ1HhzjSZd2iRBEk7hSFsfvGXSjh+ZHB1F1e
         VPRlKcz4pLXv/oH/QfqiOWtYKMYSY54bUMK9+i1iSoz2fRd1MF2WlvHbUiu6ujVqRs1t
         iuyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797989222; x=1798594022; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
        b=BT6l46YDBZxB7sczUoJP3v7ry+QK7zFo7xuKegqlH8/yCePgd+wVKJ2BcBzFmc2bki
         FUadxByggCKMOpUVmVW/vESeKiA9t4s+QlE11HKa2SSgmd7loObkErCZJ2bYZq6MjI2C
         1yvLiWoxsRTzVz+ClXrR8HVB/P2bDjCMZfqZ7m6U23V5eR+bVMcVhWUSlzmr3yLeSWIl
         /kk+d+sbqv30U9w0Ka1f8gldyPlxWAyjIfsnAByICus3Uc1xf/9YaNTEsVft6jRZMfyO
         1ZcXY5EZfcYt0tEs/Uk+0WnwyBa3OakG8gIun0V0eeWq3SasD06xpSPkM+pEirOaWpqt
         1vYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989222; x=1798594022;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WwStJCNEPIX/W4EAq5Eq/WDeYnMAou1ak0f7iMYFaAM=;
        b=A6JUP2IzT4mZ+rWuYxbzBN7bQyRYnhuuA1NKqrASrInnlyWU7Q3dJsCbu3VL9Mht4Q
         E1XcvJbegesI67xHMJkzfV0rFfF78KEH+HdrOUJNHlTGzrrVdFekvsFLXMPNiogCZivB
         d0hvfZiUDBUoRywfA3W0SywNETiByFl7rVXYtSIuvCwWwGnONkCd0sTsxQ1KzRyrSDcc
         Yu00NYBU/24PaVktPYEfoFGIVMOIz2rx3s5FgbxsMCGEhkD4/mDgcEUhbcf7DECXste+
         NpTDSGEix1XXLV9E2H5epjQuQ8mN+Lws5GTlM83BgO9RAi9gS6H/D0O1f0D1gG55mPxp
         FElg==
X-Gm-Message-State: AB4q+uGbqKBIeH2eY7UI5F2Cl3V8d2+T5R99WXYftkNG1WFk8FdMtTa4
	/D5csBI7n9ZGR0tUt0vsyDnRf2lz65rGYPWcZ5vuSqA16hpFFgCDrRJmRZD94V+E98gcKNHn0TC
	pHPiizP53ERFFvqy4OqXCbe7xc2w2HmQB6OZ6eco7
X-Gm-Gg: AZFdTZd6oD/OOoSdk3t0MFL2r2XbG+4FdAaEhPLViy2pF0f5H3vCddEf7HS+bpsmjNh
	iReDRerpGMu86gRMFYiHXt2tpYzDoGOBn9SL895WyYpZYianXLPUQ6OBJV46GyF1scr0qrvA1LV
	hsF/m7+224QrUYsln50HStx7gyIE4yOTB26pq+PxnZf4wob7QN89JFpIH6ct/pJDKCwsjSc/kMH
	ix4jzP1KOMtue2vAdNiwPBe75dEe72NKjC+0Ln/TLn2zXxCgoxOfI+HIM/U6Tzj+LomXHWjWEeJ
	T/YE7nOpMVE3KvRfH6J72mzhD2y8n5QN9aNjabGe2KxeewDVNhj2H1dO+10MunZdn88lKUcxfPQ
	Zs5k2F61v3NVFQEkmNei08eZVEHcl+ZC9/TheWgDRyEDabuLgIviK8CfCaw==
X-Received: by 2002:aa7:cd43:0:b0:6d1:8eab:f4c5 with SMTP id
 4fb4d7f45d1cf-6d29262c449mr93079a12.12.1797989221500; Tue, 22 Dec 2026
 17:27:01 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-10-powenkao@google.com>
 <sashiko-outbox-284311@kernel.org>
In-Reply-To: <sashiko-outbox-284311@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:26:47 +0800
X-Gm-Features: Aa3M54qgTnIGAzcXosqPFAY5TupBs-eCjBbYQ5FShVEwBGXs_xYdOkgZaPUXMaE
Message-ID: <CA+=0d2bnkJdMZeg1rO==iHqFc2Y9uGQ_22LMooq1KByvLxA+EQ@mail.gmail.com>
Subject: Re: [PATCH v2 9/9] scsi: ufs: core: Schedule EH and fail retries on
 resume error
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:50:59 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is this unlocked READ_ONCE(hba->ufshcd_state) a data race against the
> plain writes to hba->ufshcd_state?

Will read hba->ufshcd_state under hba->host->host_lock in v3.

> [Severity: Medium]
> Can ufshcd_force_error_recovery() race with an already-dispatched
> ufshcd_link_recovery() and leave W-LUN PM unrecovered?

Pre-existing issue; this patch does not worsen it. As noted in the cover
letter, a follow-up series retires the lockless inline
ufshcd_link_recovery() paths and centralizes recovery in
ufshcd_err_handler().
