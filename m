Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682072;
	b=GocDJnKpzLagrTq3BvgJ4ifMJeYxUwvfjzKFpRKfGNnEF07SMwwjXGwPzqqF/rVeoEVQ
	 b9Xba1jScwYn+9E4Wyms7X6a2DvAQ9BsVWWbuOKW7s8YnyoE0nb2fLR5Eq4YlD5Wlz+Dp
	 wIMu27tpMYyyzkHvp1g2htOo4SNXDinWPX0y4HRYaxYwSAaLkPwdYyQab0cMU86UZpzw5
	 1RHCYiqEc+lobODIuPfrhXLAoWfm2j3DiInD/up11gjeOEEb2h1+SO2rB6+rI7qUWOvRS
	 Zne7YG8Hh3k4aScuojqgitfoMXQRa/p+0LEHzqilhHLtRjAMRB8gclsIsYQh/oTepGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UV+Hmn+lBmVSR429fQHRytc8dEKnxob4wHetDgLGmRo=;
	b=ohtKltJLmgzZAQjn7mwPMO2rOaRpaaUbxXa6FfugB+qbymQt312b/EsmpVsxGAA2bqxT
	 anTKT/2AmPjKs48UM4ixQJ08V/wtivVLJY2OjO4SNG3ejDvqq/1UPVZsu5M+zQiyqJBuX
	 b9S+zlz6b4Mwq0hZjNOMt3uGkYnQHVQukeqVZOegu4Ofd5xrql4h+ft337daMZiTcxNbo
	 Gy6hIlIV+PkbFT79gSHvocmZcX/DtCjHQI0DSoAKpMwp3QnEIoxbIG0Vl3zNLqaFC7/Lm
	 s4B+tbRkDomyTlWP9k6T1DkpoIPS3GjpuuVN2Tgi9el9ZYz764xsNZZd7nrqUnZKZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OZFqy+YY;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2F5606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 01:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OZFqy+YY
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4k093q5qh6zlfvpW;
	Thu, 31 Dec 2026 01:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798682070; x=1801274071; bh=UV+Hmn+lBmVSR429fQHRytc8
	dEKnxob4wHetDgLGmRo=; b=OZFqy+YYpFBdaq/rqKKm1WGBWMBZiDgLXxpW+b18
	rkrotRalZA2vvJmfvJQiNHGFS2QTEwIY7S8ZsXQ5dMaTMZyRdCEjw7ye2ZkuygdV
	rLmzbA+8agpCFLeHCabZMXAIwukOKt9ShoE6v2SnA18E6IbWJ2nEOuDR90d4v5J6
	8+K7BaopKgmGygAmtN6ume7tmCwFqc0Mlr11CQEUmkAkWY6sgkPxgbKs1qyifSnv
	nb8geeaz4yvlEpBf1Vh8pQTH6NJdx+fCv1et5cYm7PRlNqkIzsBlRsdOrlxK3Ope
	fuRRm5K3F0AhoF4qYhCKiHjIa86rfQf2q0BxJdfybINPmw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id INhI0LtqwWzp; Thu, 31 Dec 2026 01:54:30 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4k093p4qjyzlfvpM;
	Thu, 31 Dec 2026 01:54:30 +0000 (UTC)
Message-ID: <4f14d7ec-5e07-4e90-b6ed-b39defa1878c@acm.org>
Date: Wed, 30 Dec 2026 17:54:27 -0800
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
Subject: Re: [PATCH v2 4/4] scsi: ufs: core: enable clocks before IRQ in EH
 prepare
To: sashiko-reviews@lists.linux.dev, =?UTF-8?Q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>
Cc: linux-scsi@vger.kernel.org
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
 <20261230-b4-ufs-core-fixes-v2-4-7be11f7743e8@linaro.org>
 <sashiko-outbox-292706@kernel.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <sashiko-outbox-292706@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/30/26 2:43 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: ufs: EH prepare skips IRQ on clock failure but still
>    proceeds into EH
Please fix this.

Thanks,

Bart.
