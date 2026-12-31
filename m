Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759371;
	b=UiQOm5hpaSqp1pOQXSFBuhuAbsz0SL3G1YDRuof8ZsD0+ZWeFaM58YZyprTy1fllvZ3t
	 AzZ4fgNNVcOk9F4mTNIA9oS5+MpFErjsP9Mb+SijBMkWj2a1unuG/+mILQ1qNqtkh+4Bw
	 /Gxcz/za8QSB9/Tp8C5HHzGdPG8ee9pZ1MJcSJuLMxSpcbDQlC7ZsSYu29ourY0+Y/o2l
	 rxqBZrLEnTGNO57RzMI9NUSfZM6qvypwmIAvQhpr7JHnDEsRHAtZnjq8KqO/FzGjTcqwy
	 vAfTg9yemNQ3MrzSm1N1pVy6+t5MkM31Xg5fYM+oHH/vwvzTTXSeqz0PZu6KFTWr3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759371;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=5qgWwLxMEUOfFHN/zhjmJLJ56XW7gf8ZIavOJtk8apM=;
	b=YU/ofNkc1EEQ5eH1A6XS+2+yBbeSUZyZN1NnRmEe2L9SfdCkvCGlVxBSwD8i7qLLKhfp
	 m7e9lJkDjQEMkR7603zFLHHGWv921wzJWyzixZoGmM6xWi0b+oooO0M9miABQqV05DOZ6
	 mTdJgmKP+4x6z5FvaFcUfVTsPCREoZFoIeldn1kga0pkD58uQkxr2XEi5sP8dZtIlsfz4
	 2kXtG3ZZZMbAj/ovKmYAkgNHaMUcx2zzWmW6vyiPsQHc1P5VPFKvYrqwgnnOSirTs4CfS
	 B/8OQIsex0iCCKfBvOLlGCqW/XS0XGbsLxkL5HT1Xn3kQb5cdVYczEld7AOGsSwD50w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a+y6Lfc8;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4CA606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 23:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a+y6Lfc8
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 20E981400064;
	Thu, 31 Dec 2026 18:22:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 31 Dec 2026 18:22:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798759370; x=1798845770; bh=5qgWwLxMEUOfFHN/zhjmJLJ56XW7gf8ZIav
	OJtk8apM=; b=a+y6Lfc8UoRNteCljJ066BhxNQgVx8SG8LRboiTZ5hloexHm6Us
	H0vfBur+li6YMELaPCKmTGmF9XvmqdbD8ugLCLsS0PhZvL1nC22WIaqkYT9nBO8N
	UwuL6pwuRErv9hchg0Z/nAa4cbg6EyBmBSuaDQ7N1nqwH8rrEOPxvTSEjeMoi9JQ
	CjVzF8aMKHXCzNh16NHfKHP4wVY1mfnNa/jVoYRvKDqeqoqRKLXbjZ6jdUeBBeQc
	GaGH/+Hsbl3wbDJNiBFFR2nf5f/oJdBaoekYl5Kd1jZYDkkHBqwjOwbbCF9+9yBL
	UWIki1cBGYVvsaygMXYm6B+7kJsEsjZb4TQ==
X-ME-Sender: <xms:yeM2a6nEx21NSCLsEkv716qSTR7M7a_0iFCY9zodcDKWd1OdH8VAJg>
    <xme:yeM2a0GWWBELHVQIZJJTEx_XU3Hit6tHphG8k_La78d_-oZPO4_68YN-26Bt488mJ
    k22hQ1fys_Kl57ZglXfJCd2_2LNLdthkf8EJ-yS7vUElforhbO85oed>
X-ME-Received: <xmr:yeM2a6475sb1lkb7_boVF2KNtAUENzCW0h6iKigfFku9Kw8QeMtEst8bFh6Q>
X-ME-Proxy-Cause: dmFkZTF4pBsyKXPC2sxwnBU830FbTN6wt5m92ZoB74Z8eSZ3nd/oF6jVcZP2TML2lwslve
    qjFW4CerfE9KPUFumpwEe7mHbICm1z0dH/+O586XM+0XPSJd7opa2AHvPYryrM5PDfTAHP
    NBMaWLIRr8VmoB8+wck/tQ5NyTrPxmQN5awANOgBlq0eUu6wkOqi8AcSY+z6Hl865Zi4y1
    WFZ43gYZqt6D3Y8lkOeGUn/GhXBqKZuDNLnNx0rJJvYp5AOSvpfoPJfkGSuFp+xmRD3Y/m
    zun5ZYhHmQ6ByHOCut2b/fSwUJwo0ULCv49Cw00CIvU3AjU+vr+XwDEm/YXO9XGiXRVJDm
    G8KtDFKt2RFdm7wUn60VjxU2SnraMDqV9trzm5ze/+VWWQiwwmzMeSxFd0beZwbXapF1IV
    sEUbqHFQUYGyQCtZeHQseuS7IP0PgaoYOLT0mPA/QN4PFT0zg1COxiM/JrgwkICPZwqLOx
    i3PEO2KLcL5r2D6LBd8P3VdYBX8nWZAeHOf8YzcmX+dBAMjWBcmSBL2ojtWclyXgZ1fmtJ
    O4AoB9FjWquopL2ZEt3sNHnaqDK0KhTOl4gP5V1SJuYIQEpfSalhDfn5rOVWJWxXDeDARR
    PojHyxpZmPzGWTf5JFt5oMjJ6CFeG5hdrcRswPVsewlnoiGs9K23KnohWRGw
X-ME-Proxy: <xmx:yeM2a0krvQCpQnt1DkVK4OR6DC5fCi986pXFcYwRPLj5KzKTlj2Lvw>
    <xmx:yeM2a3rYb8IRtfJpqJQ_q-Xgihx2Ws59Gu0da5f3o6cBsg614W5QOQ>
    <xmx:yeM2a7sn4vQUTMCHnFS28H5BRfUl2c_lRfVIa3yGfy98oSXtIVqWKg>
    <xmx:yeM2a0FIO7IW5IkqFeyTk2oNU047K2MDl1-pwnC402PEHiUqmCOK7w>
    <xmx:yuM2a-a2_LNNffbNsOs_-kIdDPUoLHj30J17t7OXPL8KYN_mhePaYHPU>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 18:22:46 -0500 (EST)
Date: Fri, 1 Jan 2027 10:22:44 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Matthew Whitehead <tedheadster@gmail.com>
cc: linux-scsi@vger.kernel.org, James.Bottomley@hansenpartnership.com, 
    mkp@kernel.org, loberman@redhat.com, 
    Michael Schmitz <schmitzmic@gmail.com>, Ondrej Zary <linux@zary.sk>
Subject: Re: [PATCH] scsi: g_NCR5380: Use appropriate iounmap() or ioport_unmap()
 calls when releasing resources.
In-Reply-To: <20261231214326.12237-1-tedheadster@gmail.com>
Message-ID: <cc8cb409-28ee-f513-34e8-f4a87b07e024@linux-m68k.org>
References: <20261231214326.12237-1-tedheadster@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii


On Thu, 31 Dec 2026, Matthew Whitehead wrote:

> The g_NCR5380 module has two choices when allocating an iomem resource:
> ioremap() and ioport_map(). The iomem resource has to be deallocated
> using the matching functions: iounmap() and ioport_unmap(), respectively.
> 
> Presently it always calls iounmap() when it should call ioport_unmap()
> in some instances.
> 
> A 'modprobe -r g_NCR5380' tested on an NCR 53C400A results in the message
> "WARNING: arch/x86/mm/ioremap.c:460 at iounmap+0xb0/0x100, CPU#3: modprobe/1097"
> 
> Amend the code to match the function pairs ioremap()/iounmap and
> ioport_map()/ioport_unmap().
> 
> Signed-off-by: Matthew Whitehead <tedheadster@gmail.com>
> 

Thanks for fixing this bug. 

Acked-by: Finn Thain <fthain@linux-m68k.org>

I think the bug that caused the warning comes from commit b61bacbc2bf5. So 
this needs a suitable tag.

Fixes: b61bacbc2bf5 ("scsi: g_NCR5380: Merge g_NCR5380 and g_NCR5380_mmio drivers")

The missing ioport_unmap() dates back further, when that call was a no-op. 
In anycase, there are no stable branches that far back.
