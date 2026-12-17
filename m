Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531403;
	b=UT/qYo7wd07xumJBTPcb9mgmk1ZcvDyidNchA1+blaWDRJNLglEybSttpEqC4FCSQZx2
	 OOwb3qUxZk0uiSa6b/FMx1L8rlYjLVnLKa96+NlK0wKMnBmbaq3OPrYSYllYp8yRm049k
	 p0CGELVWBuaDE0TXUROsGAya+3yZjc/cZQ1q4umSjsr+Vzv6C2bVwElqOMKKewShXNRJP
	 TG3NOMHhgUgBjFFN8FjnzxlI27KVA/RNgx2S7mUetpCWp9Wy4l/25HqFMLLEo9Hr6RSnj
	 ebx5XOtjqSAfPpa87rtB7aRMb7GXcphMfvrwQ5aNdRNwp5Z60eCCKriXIFb7RFfF/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gGuYRXTGsWSNg0Jkd1GtDmuHwW1Zy9/8X0a9kYbuEIw=;
	b=KiBm1Xfd6Efl3OWX2OuuS30zrRJtIah5w8OWCkDZDvdmPWPrWTVYaJT+Z7/ra6GUvkwk
	 aUAKzU8fcnXeZXfHRuCAT4xl0GjPPpfgS252VqZb60SEWoAgQwOonWUUcM0WfbarNaCWk
	 YqQsc/CznMTeHt4zIKR7UBUZK8USx8DQ0r4ex68Q/4V7Thqld7dI6pRmfAIEqPOe5cuqo
	 MHCMUal5AhaToL0T2jrkRlB/1RM5tL34lX0vZIkow2PTw1aPazXTNX7pdVBGtmdLguIF2
	 C01ITTo3SpCWDc6ERMLe/N8efLYXoIv/uCWTQL4ZCTMnHXYxZN8tKX4tZJh2lRV24dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=q6zswvRz;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5469606A31D;
	Thu, 17 Dec 2026 18:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5469606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=q6zswvRz
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqzWZ0wyhzlfvq0;
	Thu, 17 Dec 2026 18:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797531399; x=1800123400; bh=gGuYRXTGsWSNg0Jkd1GtDmuH
	wW1Zy9/8X0a9kYbuEIw=; b=q6zswvRzR+vzFPBo3uFFobsovLL1pi5LQCCrRlJW
	S1c21YfUoZEg1yqRgLMz7hRVlzCqgHQkXVrAhEHLEVB4My1GGhtDBGBKfq+OUbcy
	43fED+BYutArtedDMvCEKjRysXY2CAc6C+KTmjpcL5dEizjMFelBTJXUDT3pe2l9
	ZrUfPrW6pzfTSLhYpC3S+PTbV2KYi3mvN3UvUOpv2fPkSRkAj+UQrFzd7MfX8ISi
	DtfDtUyP9k0krWb42/N+6AOM1zTDwhKGfEEKUnsWglzXlwdbS/kwWsppaBa83431
	FEkkNpxL71hojuOHHZhtnTsMZlSafTG4qAnLdhniJXUo7g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id eBQr6ahXQ1QQ; Thu, 17 Dec 2026 18:16:39 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:1926:44f4:594:6e36] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqzWV2FJNzlfvpy;
	Thu, 17 Dec 2026 18:16:38 +0000 (UTC)
Message-ID: <4d32d932-07ba-48fa-a41c-ca5025401163@acm.org>
Date: Thu, 17 Dec 2026 10:16:37 -0800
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
Subject: Re: [PATCH v3 00/12] scsi: Fix Critical and High issues reported by
 Sashiko
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Chaitra P B <chaitra.basappa@broadcom.com>,
 Chandra Seetharaman <sekharan@us.ibm.com>,
 Damien Le Moal <dlemoal@kernel.org>, Douglas Gilbert
 <dgilbert@interlog.com>, Hannes Reinecke <hare@kernel.org>,
 James Bottomley <James.Bottomley@SteelEye.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, linux-scsi@vger.kernel.org,
 Louis Sautier <sautier.louis@gmail.com>, MPT-FusionLinux.pdl@avagotech.com,
 MPT-FusionLinux.pdl@broadcom.com,
 Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>,
 Ranjan Kumar <ranjan.kumar@broadcom.com>,
 Sathya Prakash <sathya.prakash@broadcom.com>,
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
 Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>
References: <20261217180314.3449707-1-lee@kernel.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261217180314.3449707-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:01 AM, Lee Jones wrote:
> This v3 series reworks scsi_debug COMPARE AND WRITE zone state handling
> so a miscompare leaves ZBC write pointers and zone states unchanged, and
> updates the _base_build_nvme_prp() kernel-doc return description in
> mpt3sas.
For the series:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>

