Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682033;
	b=rnu0NpjBlSePz6N4eh3KusCEHxh0t6DmxapPIFhoZmtfLvFM80ZrUP4LeMCImbna5IuI
	 wQIuo4W8V/0Qidd7GNT6xUt9l9kDp5k65g2cHcZ+zCrdzzST2PhHyX9Y4dVKJtyrCRt45
	 IXnPsvWALyVUlEywmF/6Qgz8cdpoFGsn35ZGt1IOZjMHIWgectKTDessQWGHofe+DefZw
	 j1apTaM6lkGNlK7px/l+58obL5d3okOGjKW1iidM4fR3lkFxqw2dbgJZ8iuyenrn1KSOk
	 X3auXPIikkV3/s3cXbDflX1aO34xNyPt3WD7UTdjdxch/VM+MTqRxg82GXW3WYl/f/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FRIggP1YvWWV3rj+5WU1Cj2nMoZrQOSbDSPE/2jMC40=;
	b=L059/UkNOntDI9hZsahRVCrqqctqaVw2HiRNz7kSG1tegkLIDm8d4jIBE/4XZPZJySTt
	 rzfQkYJKOaelV5nH7jbhHuScjiC28baS2gRT/MOFlG+uxTGVj9go2HHyf8kbVL6w6b//f
	 USzY/uwANLn8QORJkXS4ouUMVs4JeFVpKI1bQSgd7QyXov6U1MOeyYVb+ZvmKAP2PVPMM
	 gDwroA2etjEM2mMwwAOmYryovXefWF/08IOqB+SWNjUJWxgEj7bkYIE6VbyKEABIgeqLi
	 4WQbvzZp99VYoyZp8ldDRlNsKRktEnZPDDC88TWgF0jRW0A3h+NMcXHTL1IoqLD2fIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=eBUcvgXj;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19718606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 01:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19718606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=eBUcvgXj
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4k09342tYzzlfvpW;
	Thu, 31 Dec 2026 01:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798682031; x=1801274032; bh=FRIggP1YvWWV3rj+5WU1Cj2n
	MoZrQOSbDSPE/2jMC40=; b=eBUcvgXjPsUSAGf3XomVGqZikTxfm8KV8Nf86cqp
	DHrtWW0l6PIDmclJXUDLi9ixcAUJ3lPDMBSNkwhByUrm9RG5QmzXmbpNgGre13qk
	+eTtlKKFW/ZqUG8ZVIlAhw+mRuWt8/hYqBptBbKSSHKV0OtJgUOdApuc7emEMvIP
	az1Dr0YAEaqn6oFaswLswtD6Z/Wxuv1NuW8QBTLace2l6JEThvEUwQK6yCJbNzto
	gNwcxNQADEfOQiHo4dYrheVvRplfjGVwJ6A/bnE+NmM9u/mUTxWWHbGaCwckuqiv
	FQKEFCQkDIiRLosfLa444Dlt20WAyzByZ41hwz2HvTuLmQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id KMGCN92U3Gzi; Thu, 31 Dec 2026 01:53:51 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4k093345DjzlfvpM;
	Thu, 31 Dec 2026 01:53:51 +0000 (UTC)
Message-ID: <9c0b4292-890a-4bca-8903-de4151d7901e@acm.org>
Date: Wed, 30 Dec 2026 17:53:48 -0800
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
Subject: Re: [PATCH v2 3/4] scsi: ufs: mcq: include submitted UPIU IID in
 REG_SQCTI
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: linux-scsi@vger.kernel.org
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
 <20261230-b4-ufs-core-fixes-v2-3-7be11f7743e8@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-3-7be11f7743e8@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
