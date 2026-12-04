Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796380247;
	b=jIjw9xRbiX7ABtGIcoaHQ03gV2Ua6iBjQS1gp8m+4EJCPqoa1Z9fmalDsclYDnHrcBuh
	 yvwnyC8DEowqXceAOwhBRPzMY6sy4R92ZfQMfhoNezENUC/ISeFr/BD5VPe5oHYgZGTuK
	 wcKutJ9HjCy8PihtsdhQdlJ0ngaGY8De4P/+Z5q9KM053yB7xz0RAFkI1JtQQp9jHAs4g
	 FmwkyYoedx4P59+Ljecsv9rEAS0Wjj5C2jTRAs7LBqoklHUD4lCbHmcX+KGfSxT4xJErk
	 YQbPlo+k9SdJY1yfA/+2HFqEYAXmuOjfFd5s7iWdcVGtBhbgbg6ws6Ujo5bY4SrLvcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
	b=1FAdWGvVPw/x9Yl0SI7Bz4u7H4Hf9thV1tHX2KXfkLFiziAAIxljypYOFpFEMlQZp83B
	 zC2T7bn8z9ReY5sGfP/164RitVd0Y2veXDeZhx3VUb4YtEI3Y5VCoTgXgMtVW4ONhzGFo
	 u1ISdLZH8a/hp5nvqktfRD2wRQ4+XWh+WTGqkQOO0eTewwhoJBd7nNddGwFXvtlA1tq+n
	 zIHfX1aIbN0+YhjRd5KaAa5maLvLprdgKJLF7o2MFBaJFNbRNNozCgroN0hQIXrtIV+y9
	 DeDbSbpL9rUClgQxavHm5X05soaLDojL1V1tt67xs/0ljJ4YmuSy+rNWbf4aPjHCjIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exein.io;
	spf=pass smtp.mailfrom=exein.io;
	dkim=pass header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=Txpd2N7M;
	arc=fail smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72CF606A32C
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 10:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72CF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exein.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exein.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=Txpd2N7M
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso937466a12.3
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 02:30:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380245; cv=none;
        d=google.com; s=arc-20260327;
        b=Iz3xkr9x+P5PF+rhKDozol4oWVESeXiSrnyDjq5ljZwx+qWQqmzx8jbCe4oC/ZKeVP
         5YdbJtEeZKpCLWvEzwJPGls0TljAuwFeJfbuVNBoJQaJYiYIn0SRUG0rkubYgPEZF/Be
         SzLGv5OcGjE7peweXc09ZGewFBLXRU6NR9l/Wq9eemYivL/1HSSqegfyz5mEUKYB3rvh
         SEbrnN/O9I2Z3F3MDBImQxMtdzWl02jmNQ+OL7BX2fA+OYRUjPnP8NX4i9o5vTne48WY
         5g2adl3laygZeLKADkHA5wpbiCR30taRzWOOf7sBvY8Z+PPcumrOxZfdkPKevpyxZhzY
         skeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        fh=UlOKP+9oBEEFmrZmbUZJ0WFmVc9u2I6q9MSkg5yQLHE=;
        b=L6nl0wLDMnpxNcUrZQEr9MfxCDa8ZuaiNLgZU3k739PiiKEtJ9EZuMp0v7POtlTO6U
         +tdfL3xdVcoRNIwmy6mcsMhBM8Qjwc5SgBZJgcFl1fD7JuhwBVFdLwlskZhq5yusrit3
         pnvR5la9lBgyUIjxbH5k6/+24+FYbcJ3++/syQAJhQB8gjOrwf0sRrYfrlfieQgd1u7J
         he5ZBvR60QJBYmWjZrM8NQPLEN5l8zvGba2nAmKVwMknx5/3ofqYWkQ138vma8qEu3xK
         m0bOs65VXa2Z1zlKlYXkvIgCDtafJzBxNNQjkB+F57s+lTr+WVRGH/cmEEpTrEQLZ2Jo
         CyAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796380245; x=1796985045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=Txpd2N7MJPkv0xQeIB8f4czpTNO150PRMHsTN5zB9fDzgucsa5qKHMrlgIdSISG7KH
         iDaUW/s8C0tGMcgRlzhVisDl0OfPE9wBn1HWo+7pQAXJ+TFfY7n0RZ5BYb6je8kMYLko
         +WkKcqPQLfYRR1VmW21gqh5UEpOUKlgi73qcQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380245; x=1796985045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=OcDT3sheSJ5DcBBG4fXAtT3KDr/1+dw2urpRYcvYWhZE0dZrrcdFXnhmMqem8pyLWP
         kLiUIboUv2gdEE93Bch56aTf/WPBlA7s3UaHwdfarqIS4YMEcsu+wgbPCbWdGnfTi7ZD
         jPdJbbB2HKw2bFbQLXYo4AxhM1vhOhXw19nwoMx92aWKpYNU4KKd0FkFmgZJOhhRe7ao
         17SQFrzE6svqzRuNXLK5Zg/oSFozJ0Kx2hoSskYK7LkWIi8gupU7wbMpYkQBRG0vQPhd
         hof0z2YVVn/v5+yNPCX7E+NuyLdC9po8ls1uzgxoZip0LYV/YRrd9W6Kka0WAnWVN0uD
         EMmQ==
X-Forwarded-Encrypted: i=1; AL+hErHuFN7e3dE/XUPT0JBBPsWX7XucBndYfFb62bM+lRshV9QkjBE3aA3kZtAA9CGCu/kZCYVA1a9xf831@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bt9P8TGSNd/v03C71JrA4NqLU4sfw26Q26QgYFTvxbQr1qQha
	g8vRQdghFIZaNMIuhCp43wK4KIQBGFjIBMwwrxfykYZcnrdA3UmM/S3WKgXM/V5T9PMiK5YozY8
	O4SKJbWjmUv4X9aWX0v4tDwsA9t6iVR4AedbgImntYQ==
X-Gm-Gg: AZFdTZcc5AhYL28PycLfxYdQsr1wDFaz9GOJdDgRExSWsC/tNcT5nU22fHnzIMUEwAa
	deAESUExyr1i2GIBFJYTSxNkbtm6rtL4g7RHzG1ZOoeT47xg9UWA0h7Lr4TM/xio2+mexbnuh6g
	7VXLvmP1GbgpZkST4oGqKsgYB209p9E88m7Z0M98Vsq5HUtJ75wuTSBg1JP1KMVy3XA/1ItUsDZ
	jcBPeUzuoDFA7wmQ7XlA4r8M+RhR+5WEusCul+yuASwF9Bcz1ahLIfZPCwfYOpkVYymvzxico9g
	kIFjkMoXAtQl66eEJ0HFiik4oaF32q1PsJFH8nrvJyQoW1VamZYiC1vTXQJZAOVw0I6lNvO7q4d
	+lkQhp4yh5xhJXY1RQdBHWqOMSb0Mm/t+QgW7XKzXXCO/sYDmMe613EdUtNgmF4OiQaZcnfIg6A
	LQSQupjMNFmmpDqQHXW35ZcntwW7u5LHKNbSx0D0b7/n/aiu8PzRbuPxl0vEioBwUacQxzvUG2y
	UnDVZoTPg==
X-Received: by 2002:a05:6402:4441:b0:6ba:139c:47b2 with SMTP id
 4fb4d7f45d1cf-6bcc11418b0mr1035877a12.25.1796380245078; Fri, 04 Dec 2026
 02:30:45 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-fastauto-v1-1-32ec8da5af04@exein.io> <20261128004417-GKB27669@kernel.org>
In-Reply-To: <20261128004417-GKB27669@kernel.org>
From: Thomas Roos <thomas@exein.io>
Date: Fri, 4 Dec 2026 11:30:34 +0100
X-Gm-Features: Aa3M54qJfB9efG0aMrxuhMaFfScR7rSbZ5zUCCzpGxskQhk-kIcXe9cxP3X1zV8
Message-ID: <CAPgnmdx7hmLp7pQXGBZpivEdpCkYvVEjoz6dusnO-7V7NYWm5A@mail.gmail.com>
Subject: Re: [PATCH] scsi: ufs: spacemit: k3: change to FASTAUTO before the
 FAST power mode
To: Yixun Lan <dlan@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>, 
	Avri Altman <avri.altman@sandisk.com>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending as plain text, the lists rejected the HTML version. Sorry for
the duplicate.)

Hi Yixun,

On Sat, Nov 28, 2026, Yixun Lan wrote:
> I actually do get report of this issue on YMTC UFS chip, but haven't seen
> problem with Kingston UFS chip

Good to know, that matches what I see. I only have the YMTC part here, so
I can't tell whether the FASTAUTO step is harmless on other devices.

> Vendor provide similar patch for this, but I'm rather skeptical on it
> as a proper fix and ask them to clarify with IP/UFS chip vendor..

Fair enough. I'd be glad to hear what they say. Could you keep me on Cc,
or forward their explanation? If it turns out to be a PHY setting rather
than the sequence, I'm happy to test that instead.

> FYI, I'd expect to see basic UFS patch merged first, then we can address
> this issue separately. Besides, I do have several boards on hand, but none
> of them shipped with YMTC UFS, so need someone to help reviewing and
> testing the patch.

Agreed. I can test anything on the CoM260 IFX with the YMTC
YMUS8B5TH1A1C1, both your series and later versions of this patch.

> I'd prefer it iterated as a separate patch on top of mine, thanks

OK, I'll keep it separate and rebase it on top of your series.

> Just curious, is "HS-G1 rate A" mode stable without this patch?
> or any specific change needed to change to this mode?

No. I re-tested today with plain v8 on 7.3.4, without this patch, and
limited the mode by editing the UFS_SPACEMIT_K3_LIMIT_* defines in
ufs-spacemit.h:

  HS-G3B x2 (default): link lost, PA_ERR 0x80000001 and DL_ERR
                       0x80004000/0x80001800/0x80005800 in a storm
  HS-G1A x2: link lost, DL_ERR 0x80000002/0x80000001/0x80002000,
                       PA_ERR 0x80000010
  HS-G1A x1: same as G1A x2

In all three cases the error handler does not recover the link and the
rootfs on UFS is never found. My statement in the commit message that
HS-G1A works came from an early bring-up with additional driver changes;
it does not hold for plain v8, and I'll fix the commit message in v2.

With this patch on top of v8 the link runs at HS-G3B x2 FAST with no UFS
errors, raw sequential reads at about 1 GiB/s, and a 256 MiB write and
read-back matches.

For what it's worth, the SpacemiT U-Boot on this board already brings the
link to HS-G3B x2 FAST before Linux starts, so the device itself is fine
at that mode.

Thanks,
Thomas
