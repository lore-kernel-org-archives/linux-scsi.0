Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=yF+fLMp26Iu57662L6LNmS9uzgoHEdkuzqxz85uqgPfCOnuEo9E4mzT9HRetzKMYgfRX
	 c3Bc6ScTOMROBIlKTwHxWmwOP4c5XtDROcc/ZydpqE6R9EQQoO/GqtOZOldJn2aaEZacn
	 bSKi+tIOBRZq0simDRXBdM/Y+f9Qk+SY1V76+5/u8ZnPk3shVNyM4XQME14v1FNgAYS0k
	 q056MJss3HPlR7sIcz+MBpFKkfx8j+hY1POWRySSyTJ+F4Pps5LKSTbFZnS89z4eXDO/p
	 ZgRQYlKRIMAIq9hlU/wTM4oIM7GLz3r08J2pCgRZN9LYBoyKaDEagpnMJPcXwvkKEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=ko6z5f35NZm2Hb7Gw7xACh2fN2XvcIO/88fbsoHqvwckzfbb7hr6hdcz6xO3x7iSSeMs
	 q7cim/dKOIxo1P4Wbysn5cgCTYL/TNcIdXX+0l532DvBohwqg6NHQt9vJtAr4gaVuT67g
	 TXwFwx7zUeyu0WSFty4RpxMhc1cN4MTiiyimF6pLRtZvsHqgEjE+mt2zJlgv0StKSveFb
	 j1VIdu248hfYxXJu/jK+3y9s8WRsMwigqNnJkk+luI/SnG+wUAR0mqCMv7yKI+JCld1Gl
	 pmYVCq1bU54EUlUASZZpw6bRnLAOIn3rYIjpGRiO9i6gLwQ+jmLLGRU9BQpUXeurgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B01606A333
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec11376809so262894f8f.1
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=Cs8eZdvT0BhvzJKBw5RE9pmgJvFug6rlLcmEB1mno3Y6vouwlL6k7NQUipgNSatGl1
         r3xcnpGe9Is5nD9/HIAf0ytNkC+K/p0nHsZ/L2pwsVJ7BVyHK3FWmOS/McplI8v6xAsf
         yLJ6oiQRiDMP85C/ZGUJ3tz1ng3pmBJCHuDbEU3Yh84iThX0zoEJ8/ef2hcm2IRKxhwg
         i84WCqNkugwRip+v0fszY5Jl8ovqQ2ugpVo5NefbGIrn1qoSYj3GZ2xdNorMpizjsNgQ
         qYandv0Nn+FXooBw637rcVFv8aqSuorxQhw5fNbTg9IVaVXzspw0n9WKZZU4JcycDjSn
         P5mQ==
X-Forwarded-Encrypted: i=1; AL+hErEalNcQtFEG8LTqre+LTA6tzXVHExtrbIF3g75gfzSK20DXHclODAoIIDZbo+Gn2MdZAWMGXIF0frv+@vger.kernel.org
X-Gm-Message-State: AB4q+uF6BKsimQlTaYE7CWVf+XTgMt1odAmro76YO3536L+7bN+CFd7m
	P6rzwHarSBda/Oh1BSZDZyYIJ1jIc0r8gCTtiMO3tE56qPvmK8t8rydV
X-Gm-Gg: AZFdTZfXZdb3hekxqYiJ8/bZGarmyBixxf0ARcsO0vqplJ2MjzOuWaoTT7HWKtFABh5
	8g8c+vF2o0ZztrYUFhjvFfUheuN2plWrE049hfxlShf84JtSVD4jTS8aRskquEriN2tRcqSknI+
	k8f1Ro4dnPsD95n9hzXQ7mxHOPuf+eYwbfH5vswsiiABpoCHQgBux25ua20Peazy+yQzcIJ91Kj
	iaXHqSGoux7ZJ4iw2Im72NSWl2hufNKoaOTroGu0s7QwK9UMRYg4CSzW1M9D6HoWLxtELgpJsnI
	Dnu+KN8NYWvy54mWEbKh5scny45dNRbxZiiu0T0deyrZsckgy5oVsqQ4v3fRG3VYhEj6iF4ifDb
	RFUtbJG5UHgEgXY55hos6LN+PgNrmo3AQlGW/GTr6yI+BQpSl3uZ/bjEtyH4VR9o29DdJA05BGA
	lJCw7cjszhoIw029/rI22THBvdya2ciWnBaE+LhEPMQxU5cxY0oCv9HmlgMhLmvOKei0lUvNFsh
	5+lIFwjKudur6axs0BKymlpTof7fbZsWC9kOaqV9vkJ0sNpedPZ7SOWQ3BzhBZ1P+P+TiPPBBGC
	yUUQifnwksJdmucN5HpdpaDgGWYf2ANAHs35XPUiPcofHqo6GodJTe/hlTC0DsiUMgVceF/xBGt
	wEhDBguNsKcRlwNzJ6OEJ33o4qo/vLc/tnAW9MHdaR5Ys8Dy1LatSSZaBKpP89g1BnmqdgfdXOF
	rPoRH4h2dumed/qQ==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

