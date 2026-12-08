Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747408;
	b=5RfylNJ801Q/NHxR/OQMYzCbh9dCN3PoluAH+Iy43IVhkmKgFaoPqNy0e4Pa7Toh/zJh
	 LXWjtdKNmJIEsjf1bBu9v0AV6HR3zTlvdfJvR5/+9D/BaPKvikJ+dFe4mKbjijQER3Fna
	 kiS2UyR0EEISJvcq2LoJmo51kHViA5OPdmZ11JGtWzTQOwdwKkNt3k53F/emgRz63uq6w
	 VERYfcrOlc2Q2dkr8LSfj5Uh7gzwqBtcco62JDCk2ozvbZyQqHtJa9KNmehxYgJuapJhH
	 DhEAuAPzvf4eCUJp5KdJyepXFfk7C4pPAwYW9NzO7i7wlGGvq89EKUQGcn1iTtZYuJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/2qfXRPpdfrWymaJgfI/OMge99n7Fn9qXqVRg2yXunY=;
	b=J/aA3sc9PzCf/oLTLf+9wq01Yf0WBpljl50FzFoihxIoZD+6L2CGSPEnHpt7Lbldd1AD
	 oVLn0l5172rdV+zRzntvuxkLOde9AbxPZVmWhAlBlZ/t2WB0FszgFPNssWnVla7xDFbrt
	 5OpobMdU0Qt6H0GHwZ3iS9egv9eVP2UsFdwYvCPEsL1J7m46kimCPtzC/x0rsmMDlIbDg
	 /TvlxtICjKhtRSv61tw4iz49L20pE5mw4yMnCa/7gN00o7iYMPVFXDEN3eUGxObPrVYG/
	 7t6gEVNB04OJ+z38Y7ttSaevvABmxPBMkPQj0SU86FzagTkc6sj4t+606PXBTcg8XwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1jKqm1yv;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1102E606A32F;
	Tue,  8 Dec 2026 16:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1102E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1jKqm1yv
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jkPZl2Tmyz1XLwXP;
	Tue,  8 Dec 2026 16:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796747404; x=1799339405; bh=/2qfXRPpdfrWymaJgfI/OMge
	99n7Fn9qXqVRg2yXunY=; b=1jKqm1yv5BcGXSlPS3TthzrpLxM5c7qfQTHI08lY
	fWz67FMk74b42P8J6IUJ+fQSOiNPPP5b/4zDfrjc/lkQMo74WJvsVOQEoRe4vyvc
	gQTG619h3i9lky/26u4C+qhBBcNDaxxK1ONZiQNBa9tUNSoFymSIIkQShqzxDDMQ
	xC2LMCMvYEarV+JHvKF6p6CMFOglcgg1RuKOn3egSc2d2EJoJNSBLmc+Ml2WfYt9
	o24KeLDLrG7MnOni3MtWBjoLXWHbuDbKY4s4h8Wi/3aR7/ElSIeK8HWO243YUDpB
	KZD0n/6GIDCMjxWeaf8hA5/56gVeSYwLztLPirO2LaPGfQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id lq4RzPo26lhH; Tue,  8 Dec 2026 16:30:04 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:20c:4aa8:6b97:1242] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jkPZh0xCgz1XM6JG;
	Tue,  8 Dec 2026 16:30:04 +0000 (UTC)
Message-ID: <b4fbb789-3b8d-443e-8386-c29a16a398fe@acm.org>
Date: Tue, 8 Dec 2026 08:29:59 -0800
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
Subject: Re: [PATCH v2 1/2] scsi: ufs: core: Factor out TX EQTR preset
 measurement helper
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>,
 Randall Huang <huangrandall@google.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Bean Huo <beanhuo@iokpp.de>, Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>,
 Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
References: <20261208023330.1546554-1-powenkao@google.com>
 <20261208023330.1546554-2-powenkao@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261208023330.1546554-2-powenkao@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 6:33 PM, Po-Wen Kao wrote:
 > + * Returns 0 on success, negative error code otherwise
 > + */

Please use "Return:" instead of "Returns" so scripts/kernel-doc -Wall
does not warn about a missing return value description. Also,
ufshcd_dme_set() and ufshcd_uic_tx_eqtr() can return positive UIC
status codes in addition to negative errnos, so "non-zero error code"
is more accurate.

Thanks,

Bart.
