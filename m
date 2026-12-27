Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411736;
	b=Dcr/FGaHDWGbqBYkZZeu5lEEVKm4g9bztP2rFop9gFxn0ZNYysn47z5eMcmUFy1h3NAl
	 A5LISWRdThJ5o5q70aRdrdnBckrpUk5OXK2sW67w6HtzyAElj5T9EJSmTYghWSpche0LD
	 MkT1WChT7x4N/8t9457a3lSrH271+kcZK/PCjMkyLhPewBWMFzNhlUA8ewFAV/OLXwKDK
	 reo6GJlrv/4d6oT2IQLFtdkZuc4MK3YOuyKszpkdqexOXnFyP9XnJhseF/EdY/b0uCIFK
	 tqe1RMYhItEDUnIfg+8Slf46m8quppH0KWbCW60bSE3i5sJDMAFeeTZHDEAIYy0wfLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411736;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=15xrFtBmKkgL40YKtu4b5l88VteRxoQ5o9g6YNR6k70=;
	b=ZwGdF0stfNvOzmYgeZ3MxvOGfex0BiPm2Ios6aONUOui/hI6mG9ERcCmIz4QmCGR9gm/
	 IS45uIrnG0CvTBOkh+s+SNv+VzCyPmPhxKthEikaeCjTSdCVkF6BT+bu1XEdmXjNFYdj9
	 i1hJPCRZwpb9JA3mPlYo615CD2z/7uL5r+78taJfEnVcjGNewHo3W9NcIU6hsl74NsZKA
	 zl5D3NrvAZyQQ0qlHXRBoWmDce2yTjXCoiXTAF/ejV0uUtPH7alr3JWjX4f9WdmpaMqLH
	 N5uZRwGRsrhO6XMHlpNZ74XsoPEenEwx3LXbXaVFhQRFI6u9+V2bvUTEsSGaoEcj9rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFEefR7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CFC606A31F;
	Sun, 27 Dec 2026 22:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFEefR7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AEC21F000D9;
	Sun, 27 Dec 2026 22:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798411735;
	bh=15xrFtBmKkgL40YKtu4b5l88VteRxoQ5o9g6YNR6k70=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=RFEefR7oV48XxGH5lBkoSFILdxHDKZJySqv0JvHMh+LRxVRcDNnlXmhyPHHzGHlPB
	 etrYaYZFDfzTZ9t5m84zbKW8bkO/3z4UvMX4a7fS2mVy9trVZaO8kC4g6hVmPdeXpN
	 CxpIO+0dkndybXWhnsaqtQK1J9hkPBxCdYO3kjy/5HOkIRBQaEv+sZva/mVyA0xUGt
	 9kIWWSJha481LlBG4nPu3/MdE0jCI/U9aK4D+07Kwr0FftrpYd8SsJNF7dRNg75l71
	 cX7Az7G5P/6Iis/W68GAUjKRYzQHTH5BlzKFQfnq0kOl5gUTQT3w4OcTrW8hDmLgXw
	 kEbZCkaFjYPqQ==
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: "Sathya Prakash" <sathya.prakash@broadcom.com>,  "Sreekanth Reddy"
 <sreekanth.reddy@broadcom.com>,  "Suganath Prabu Subramani"
 <suganath-prabu.subramani@broadcom.com>,  "Ranjan Kumar"
 <ranjan.kumar@broadcom.com>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K . Petersen"
 <mkp@kernel.org>,  "Laurence Oberman" <loberman@redhat.com>,
  <MPT-FusionLinux.pdl@broadcom.com>,  <linux-scsi@vger.kernel.org>,
  <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] scsi: mpt3sas: Fix use-after-free when dead IOC
 removal races with hotplug
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261222050014.12237-1-zhujia.zj@bytedance.com>
Message-ID: <yq1v74eqr01.fsf@mail.kernel.org>
References: <20261222050014.12237-1-zhujia.zj@bytedance.com>
Date: Sun, 27 Dec 2026 17:48:54 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Jia,

> The fault watchdog starts a kthread to remove a dead IOC. If PCIe
> hotplug removes the device first, scsih_remove() can free the SCSI host
> and its embedded IOC before the kthread uses them. The PCI device can
> also be freed. Module unload can free the driver's text while the
> kthread is still running.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
