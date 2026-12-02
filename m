Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230678;
	b=NrlEXykGYA4oeINmVQ9b52HxazCeza2zeUGivZ36GHcIavRkd3g/slsWarnrLAB/I6kz
	 EzGFN82ZS78qEKqmuQkJJPkr3joMq1T9suflsZpI26OKLqtkPLBsJNPSy2HZm1c1hg4Ry
	 yWsSrksE7FmnNor2MRi6pMGcdWItv7sDu9gvcIDAmWh83zSk4gq+jS3waiHnMDyOzTEJx
	 0mKf+i5DhKPJOPS7zPhyDopE56sDue/V+GfrLVVlvT8DjxeTY9hW5UjVukC8nKFd7BOmY
	 xrY+TzDlRtqMAa1dbt8C1tzOddYTsCDMuAmD1pwNzWluhN8D99DmXEURU8oNd+Kq5aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K6tyxH0s4pj1bOz//GMgQov95n/C7TojNwi3G6hFzSI=;
	b=G8+DZy9CVX9WpJyLx55fM7FWhau01HaUsMKP+HjDJPu+CKvI3YjUq+smQld2ciQXjBqx
	 HddLTgcKpQgY8u4J0y4P1t9P3dtGVEvuuq4kzRTu3Ny83CY7PQHzmUl/BGmgn3PCPlfd4
	 mVbgm70twfsCKpTeUAN2bF0CGUAhZLntYDN7ccc5AWlC50zOovqFqCkHPjOXfWsQBvggE
	 SwQ1wb7KPLAG1nZMmxK7vyS+viCykehkVCzjJ5QfToe5QGfekITCcAiBqVQmwKlunscAP
	 SorTtFwSYSBrTWh9isfLLh1pE6CxXyUIgkP6ZUSzEBWIifxoND/AmPNM3u8m/WLJSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=2KA2IyDM;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851A606A322
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 16:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6851A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=2KA2IyDM
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jfkTd5FxZz1XMYJg;
	Wed,  2 Dec 2026 16:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796230675; x=1798822676; bh=K6tyxH0s4pj1bOz//GMgQov9
	5n/C7TojNwi3G6hFzSI=; b=2KA2IyDMK7YqNFmJfOTFETtet5W9klszqe4K4fNT
	AUME822A9sa/7Ng7shhqFc1TBZ/8eCYOs9xHhAAg+2Ivh073WYIQvD4IPnwRNuU6
	SmvXgxXDAsluBAwsSsaYQNOYTM8mZqyJiXWj19V8F6uOzbpWRX8Gr2pBkjsOUPSK
	Dkn/1eWpFg+wGLtltYG+XZijj2f3JaDALO16kWAf9w39DJv4uP0PagRId2E7B2FW
	SsqCqNkRakRPZf+bpE7Yw8SZ+L5RNnmfM7ZGIqzFsS+KAee+7ABTfpQiW6CkqbVq
	cBLzT4mIavCc8wcHCVuqxpaSJ4DJeaDy+MXLiYk7rw4LWA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Pk9A5m-nR0-a; Wed,  2 Dec 2026 16:57:55 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:2bbf:c70c:d5cd:e54f] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jfkTb1dfPz1XMYJZ;
	Wed,  2 Dec 2026 16:57:55 +0000 (UTC)
Message-ID: <a91a2b5e-16dd-4e46-b66c-97ce7a73b7aa@acm.org>
Date: Wed, 2 Dec 2026 08:57:53 -0800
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
Subject: Re: [PATCH 2/2] scsi: core: Resume the device before an SG_SCSI_RESET
 reset
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
 Alan Stern <stern@rowland.harvard.edu>, linux-scsi@vger.kernel.org
References: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
 <20261202140713.1614683-3-vladimir.zapolskiy@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261202140713.1614683-3-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 6:07 AM, Vladimir Zapolskiy wrote:
> scsi_ioctl_reset() resumes the host but not the device. A runtime
> suspended device then breaks the reset:
> 
> - the LLD may be unable to deliver the TMF; UFS sends the LU reset over
>    a hibernated link to a sleeping device, and it times out;
> - I/O arriving meanwhile resumes the device, but the resume commands
>    carry SCMD_FAIL_IF_RECOVERING and fail at once.
> 
> Resume the device, and through device links its suppliers, before
> tmf_in_progress is set. A failed resume does not prevent the reset.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
