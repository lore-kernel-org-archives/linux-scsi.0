Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681981;
	b=Oc1FZcCfaVhpQRViUksEorwA8AakKKqMbHKNJyEVJ/R2oNsdbso9aAblvUifcogFvEep
	 kUciK2Bfm+kj1is5jUXVAlPcbSV5vlVh0c+Gzd+kojZkYPfm4XXDv/mDcKzTmucTHjgvv
	 jEe2r6/+Z1xtmtZ9lTcAEiA0mOJuXR6/NAB8i3z3as+eh/UCfUhT45+mlpDMJp0LJt1kN
	 l7ALs5GkyXJ/yh/wHZN1XKGs1N2yyPGC4Vu2dNT0xrxYfVuEcqcvov2bIZZ+QkMD2Reli
	 EIgIBwgTIIgmwZeQ9XOA9t8iToCgMLrh/AonYsjUT4T14yOfRgL/+nsan078mXyW5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FRIggP1YvWWV3rj+5WU1Cj2nMoZrQOSbDSPE/2jMC40=;
	b=JvezV4go4Axwd+wNZc7sXCR0FKzJypgnRrHLrJz/Q0zdNTSz5IiaqSOT0fR1+T7AYc2S
	 gZ/gJKF5ecADnIVN9M/HSXmj8mL5Je2+E9Ypb8LNbiT8/ZM09qnssf3M6XLoqg/m2yYOj
	 tXHwDys64vcd8JyoMQ01qKkWMafh20X/s6MqqLht44uiQPlGU7w3v9DhRl5v5hE0iJqln
	 Nul/lFGqXzyddQT7w6yVWuoj7kmFs0cROG0T5YMRJZDTtwchuzKM9UGpRNsVa5LpAQxSr
	 bplwHjr5UlaZNuMbxFk2LLbLAWzNYAS0JHm3eYAPYwEiXgN0p9pJPBwnf3GMxqKMNjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NKSdWU0Y;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51444606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 01:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51444606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NKSdWU0Y
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4k092455TnzlfvpW;
	Thu, 31 Dec 2026 01:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798681979; x=1801273980; bh=FRIggP1YvWWV3rj+5WU1Cj2n
	MoZrQOSbDSPE/2jMC40=; b=NKSdWU0Yq1JI+cQk9VHy7zb+DbUxJGmI2XqnupzO
	1A654FWuLm2QmgDn7pZ643AB2WEoF9LtgCOzErTWEWSAcpdbu6rPLBuJaR37zOXF
	bgRJ3qttxNmvmAoF0uvxMPLXlSYF8d31zqyBsQyLgwna/tpDsGZ3u+CDxEK1aa4h
	fi3f1fIy+sN0t2KV5aYufl1oguDoMzurWXLHjz2CAaqv39x6mYPINDFvQT/M/qKK
	W5Ovewb549Dib8ExCt1wiNyur3B3fbRnCYmA/+Gv1fJpKiJpMw1dlG62f7/opZVl
	xRrhiCau4XR4xzVVA0ZKCrw5S182E3ciS8jsSDX5UhEXcA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Fbl7q85BQhXr; Thu, 31 Dec 2026 01:52:59 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4k09235xbTzlfvpM;
	Thu, 31 Dec 2026 01:52:59 +0000 (UTC)
Message-ID: <cc7e831a-97a0-49b0-8602-989981223386@acm.org>
Date: Wed, 30 Dec 2026 17:52:56 -0800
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
Subject: Re: [PATCH v2 1/4] scsi: ufs: core: hold clocks in device reset
 handler
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: linux-scsi@vger.kernel.org
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
 <20261230-b4-ufs-core-fixes-v2-1-7be11f7743e8@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-1-7be11f7743e8@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
