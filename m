Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829685;
	b=XMNd7Fs+hUhe/uVtPL0AUNd0qAekyy1Bv1RaVaeBN73FWqZw5dPiwQrOpBd09tu872sy
	 nej5rtmo8giCVDlqicCdw/0si2gDZKMKLyiVswNrFdTllxEfy+b4ad1LKRprlM4T0wkG7
	 PFOaAppoucG4KiOAikUuUTnRbcnaq9P6aQzhiBxyqvCLoHPV9gWDL1z0tinO3oECk5XRV
	 NyuHQeDtCHYKUy0h2QcOWQIi/f4QQQEvJ9OjZtIrVztFi92ZEbfLbRwzdaaPf/jmzVmB7
	 1x+C9jv3Ke9u+XnPdGjro3v9B76HO2YtoPK6EEFhGXp5FU49sC03YiEdY+VLJ/Uo2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wlgL2YEy1cEPhnb/vX8qniQy00PIREZhCZmW3FgJYw8=;
	b=f04khefJvx5S80yIn09JSIVM1hc3oW+5UYhTJsfhYcbq1PZPgdp8i66peUsIV5RQCiYz
	 Aq1CM1IwjHNoq8jL5rMLNlR6zSN3xglDyYdhnOboqy0vjOmnEKqAmOwww1Yhc0EVpYctz
	 FhSgCtUNJt6fmOz1vPsFQTqMAkk5kVfz1/fsB9BX2kLZGp1/VcMR3unbYjK38AVXVeROa
	 R5xJY4/JeYmqrGCb7fq1bC5QNtX0Zx3z+ZRfYc43OttK5l9KvoE1zhXPmAE+ZGChSY/S6
	 zQXi95WUIeb2HkVdcfAa6Rw0kQ54wVHVios06fJAGFIK28QLO85VVqNMNBKMmiRnRAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=4LTAIzSX;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ABD606A33B;
	Wed,  9 Dec 2026 15:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95ABD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=4LTAIzSX
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jl00t2lHWz1XMG49;
	Wed,  9 Dec 2026 15:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796829675; x=1799421676; bh=wlgL2YEy1cEPhnb/vX8qniQy
	00PIREZhCZmW3FgJYw8=; b=4LTAIzSXtd1Y8OGyAhAldwDc2DFZBMw2WQfMfXlt
	V8Kh90PQ6865rR6HPet2jCWBTJOiVZoaKg4R2aQFpmx/U4LPRi3csyVXOBEKQEMI
	amNs5CTX6NW6D0ykSBeMh9m3pOAT5yG6pAWrwgSwz/q3/fd8KUdrbDHkYAdghUZK
	TLv3aiIyaPr00gznokgUIhK/I6DomDHH+PXzCcDvd6kqTcCkpJ/jasTvvt18YHW0
	bxC3gnl49kr6P/zGZi62ca0Am2yXErXLW+a7QLnP8gzVI2lXsRfN0l11pdtxt5wZ
	Uk1X5qlb1mqlbzxeqN6uWvEiU0bQXEp37yk2MC5W250X1A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ScS2JkPmJOoo; Wed,  9 Dec 2026 15:21:15 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jl00p5vpjz1XMFwj;
	Wed,  9 Dec 2026 15:21:14 +0000 (UTC)
Message-ID: <ebed8090-0d80-472c-a848-dd09e2ef1727@acm.org>
Date: Wed, 9 Dec 2026 07:21:12 -0800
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
Subject: Re: [PATCH v3 0/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>,
 Randall Huang <huangrandall@google.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Bean Huo <beanhuo@iokpp.de>, Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>,
 Peter Wang <peter.wang@mediatek.com>, Kees Cook <kees+treewide@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261209062318.3749399-1-powenkao@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261209062318.3749399-1-powenkao@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 10:22 PM, Po-Wen Kao wrote:
> Single-shot RX FOM measurements during UFS TX EQTR can exhibit
> run-to-run jitter, causing suboptimal TX EQ setting selection when
> nearby settings have similar eye margins. This series adds configurable
> multi-run FOM averaging and full-precision FOM sum ranking to TX EQTR.
For the series:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
