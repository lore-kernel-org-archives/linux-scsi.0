Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524112;
	b=s8+t45MRtrD6tTSUfxsbhkLe7I/QFzhOchtqthhqEz5eSdASdKA/ocTQGENzMa1xaom1
	 i1InX0APEXg3ONhZ7DkJOp/lt++0Nzd90luFH/S3osU07pd1toXdrNVnKrM8nwzLWWkcM
	 zgyrSgIiuLJUfg+7jaTkiZcukFhr00l/tJcaBbxKST9BSHkOHO4u8n8qChfG8qNonxcw8
	 kVS8n4Hxjdcg+AkJp8F08kIGl8DjU4eojIH9C7KCYEmuX4cTvsepUzrOhjxIzK1NIQG/n
	 sXFvMllqGEi9xAJ3dlNe2bHloW/kxJLFUuSV1F/8aEZo/7lWEfRCr3RBnoOBdcDe11w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qGlJwr5NI0eepdpB/sWCL9Bek7q/kAsrQqutGP0bOvY=;
	b=3i92+0KTFvFOT6lLXztt9Ex/3KuWrC+qYvd8b66vUXfPxPJCYAgXcUPIh1RzXFTTfUNE
	 /bfwhLwJmHWTUo0Z8KdsPpATUM89RY/a92hjJ0yNbnXurLRmbU4JfrfL5mLQDg5z3Ols7
	 v9H4OM6+h6gEdJQRehU/BGFjjHdHxxWtzM4yB7JKvhTxrcyKKMwV8kHDMPYa1kkIbhJNC
	 BzG1qjZHo0f6WYPrYAPHB7tJJI4PVSdQ4LlmY3Pnuf+e2l/GRmGL+KGdgc3SKVX3HZU0G
	 ogbcit2Z3tjkU0v+YWX/iSRVK1FylcggJ6V36oCYeY1Tw0yDwM9eWhnUrOhHQVKGWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3kaAJnxK;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCEC606A32D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 16:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCEC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3kaAJnxK
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqwqM163Yzlfvq6;
	Thu, 17 Dec 2026 16:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797524109; x=1800116110; bh=qGlJwr5NI0eepdpB/sWCL9Be
	k7q/kAsrQqutGP0bOvY=; b=3kaAJnxKric42Nu/V5Im19KcH5nD9GRwERxVpFfx
	DB1tW0GoYUlO8ueD7va7Y0QIJWoo/mFueoSvwYCCD6LQmpVIpChbJI4Bkw9wzebb
	iAbWjAXLFVbRIRMuQVfZLiNdb34YQfUUzdq04k4nIMy7qL3LcLHc9jaN6Q4buyw4
	Xjm47l1mN9r0Sp+3+xu5i8Kw3Bk0RuNw6U3/dAREybBjq62rxfEtEhV9U/WxFRKM
	l+HQO1sruV5fJGd3CCqkRcyeIbZ/DyswsQEqmZoBnzBweEECHD2NsnX6rLpjvBOB
	nmtCXLjWHCi1Cz62ssHsEsPL3miA1w1FnlZYs/evpp+llQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id K-e1c6wthPjU; Thu, 17 Dec 2026 16:15:09 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:1926:44f4:594:6e36] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqwqJ6Lrmzlfvq0;
	Thu, 17 Dec 2026 16:15:08 +0000 (UTC)
Message-ID: <8a103fc0-5f9b-4525-899f-1e1d888938da@acm.org>
Date: Thu, 17 Dec 2026 08:15:08 -0800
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
Subject: Re: [PATCH 0/5] scsi: ufs: core: Fix UFS PM and clock-gating recovery
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>,
 Randall Huang <huangrandall@google.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
References: <cover.1797408126.git.powenkao@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <cover.1797408126.git.powenkao@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:47 AM, Po-Wen Kao wrote:
> This series contains five independent fixes,

Are these really independent? Doesn't patch 4 depend on patch 3, and 
patches 4 and 5 depend on patch 1?

Thanks,

Bart.
