Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682370;
	b=DXln5gqT+Q9eObXu3ungZEebjeal03eaFaDAOVFlbwLl4wdsl4HT2SglH0cwfKWtulVb
	 Bb6gq9CgJHq9eg4Da96U7jGhV1p9toZwRcWiM4C5CN0DoM6HKlwShVgt8RXNp+UQRLNHV
	 lLQXPD079QBZkhRp+Pe70gdOrzejjRTPRIzqR6ms1jhyamFMAkqa0DLQtNCdzWMdjufLM
	 UaYjlLYUkH6tdhDvWuVG33FH2tzQnZICjbzwn4Pq6kUOOXw1Vg2pb5ZgmZfnduLyPvi0W
	 bYEERG6JhE7HSs3go95O4S/PLdHwNDnDWYm/uFKCq0idQtEGz+8G5O802pjcVZxfOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GlLD2qkQsoXrJyK941Q4/2WmZ7dIv9uATZJ0OcFwJBw=;
	b=i5D+H73hCpj7iuCAFKtrd9+uzskEr693ww0DN2ttBCkNPU9uDu0lprE6Jd3UMztCWhNX
	 irRpqUqMIeNi9ihlEAmKSz80GfVSWCUCX0CMCow3rcom4xX3XRluPi3evI1dQUMB3IdLy
	 Uu+lkWSfwJS4q3ttxP0gqkYPHpicxt0GoFD5l7euqKupmhbwWLvuCVAgaaCdRCV5PNYqv
	 rPeP75Ij0ttcz4qgdZFrjFNjsCLawTIZ7TcaXPKNQzSFCa5TeQsJqLJMRonfMz90QUh6v
	 iDSgE2Gl5QqsnffPTLlha7C4LrevDYt9Fbkz/pcgcNUetv+8Z10YdpP3JfmkjrgbUtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gxrvIWa7;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F833606A683;
	Thu, 31 Dec 2026 01:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F833606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gxrvIWa7
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4k099X6vqSz1XMfsM;
	Thu, 31 Dec 2026 01:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798682366; x=1801274367; bh=GlLD2qkQsoXrJyK941Q4/2Wm
	Z7dIv9uATZJ0OcFwJBw=; b=gxrvIWa7nwzO0ZEWLHMjuy5svc58L2o7epOOf2bZ
	zaTxS0sSZEox389BkMySWAPi3X9h9bsQ8kzTEWLO2LHLfXFTUBRYpMTmmsnbWJXf
	v6jmNsP8y4KLaVBB6uFmfJfcGvFYqjoXFbWJEUnTaLyeiOS/HYmLR/1Gp+Zmi/mM
	JpBG6+S+hsH+RJG954mtxfP7S1MTWxDEkufex80ahZwkMmFMSlpcnrHIPpP4Sq8x
	FFfRZlEESZnKLq87QwY+VCJVHg7kKpnugGSWyGfUzzqSk/Tc9a5GD1jCAXPpUhyQ
	LGnwRj3a7wq/HL6Iq81aaNP0/mtzPg33fA+uC/WHKu57tQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id VqLnBoc-fLTi; Thu, 31 Dec 2026 01:59:26 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4k099V2TB7z1XMYJf;
	Thu, 31 Dec 2026 01:59:26 +0000 (UTC)
Message-ID: <738a03ec-afed-4091-8f15-c78a80be91c9@acm.org>
Date: Wed, 30 Dec 2026 17:59:23 -0800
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
Subject: Re: [PATCH 1/3] scsi: ufs: core: serialize MCQ abort and completion
 handling
To: crimson1984@foxmail.com, Alim Akhtar <alim.akhtar@samsung.com>,
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
 <20261230-ufs-mcq-qcom-fixes-v1-1-dd133bd72a8e@foxmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261230-ufs-mcq-qcom-fixes-v1-1-dd133bd72a8e@foxmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/30/26 4:36 AM, Sirius Crimson via B4 Relay wrote:
> In MCQ mode, neither blk_mq_rq_state() nor SCMD_STATE_COMPLETE reliably
> distinguishes a timed-out request that is still owned by the MCQ
> completion path from one that has already finished scsi_done():

Why is this patch necessary? The SCSI core already serializes regular
completions and error handling.

Thanks,

Bart.
