Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300970;
	b=w2Sts/ifbzp1Lb5gcxtBzurCr2l1o+drM8jOtYz18tuW15S/yRyUZUvyN1nOVyJOlIIJ
	 sHaGjJQryxwwGsbWV8Ld6mbH0RnJtCDXrlOgDRe8HTVTeA/QOoOxno1fBNbiEKWduHA+2
	 /Yd4TeLLpkGw61W0DrWRY6JPN7goJLM869FUk8/nVlRXJyOsRaVhSjnMSAWbUW8XHMEIM
	 QQpw2t4S40LsjdvzbG/YFzhG6OKgiRkwcv2nrlZd9ku3t36GsTsfFidqaNXNV4itr/THF
	 n6YBnuUIELJhe4MObvzjWd+yZwtsNJS8mJgzJzuQBDV3quLM/MzPBhz9hLOgGEbW6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eQxkFRG5/E36ooLA1VwGAKpEgOaYT8kg/3AMigEPYlE=;
	b=ivyy1Lw3K+UmR7H+YdPHiZLA3xcl0WCBU+CWatqEUXWjs3xI1vtrweRGpl3l+BLvzKGG
	 h2HkjfZxRF7wqwoEqd7hKP4+nc36DJuKGXjCvHTv1sYnKu3rGD+Grg5nGSnxGddqFzamN
	 D+nC+bavL6d+LUiK6dOI3/n8K7VSg299sjpuXrVKN8KSS97vOgGYx2h/ZOix16CcnM+gA
	 o8fcu5n/Hk4ktmaSK4AJCID4w/acPuxk2PBSSJMweAZx2WjqetlI4Y3jhUa0W2yb7RJ5F
	 b4cDH6wOUWChhbbRfRu/avmWlMZaUrtbL1l2k8n+t0sTG/lgB1v6SjJMZLEQqZRBcsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=BDfhHrlo;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B644606A31A;
	Sat, 26 Dec 2026 16:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B644606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=BDfhHrlo
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jxS6w6r3vzlfqB2;
	Sat, 26 Dec 2026 16:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:content-language:references:from:from:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798300966; x=1800892967; bh=eQxkFRG5/E36ooLA1VwGAKpE
	gOaYT8kg/3AMigEPYlE=; b=BDfhHrlo06SNNmaI1vYSbPdrz0Qi6e4idJ4sn7N3
	CsYJ0AGuTSoIbRLpEB9e4fuR7gvpSBviT/0UXr8qAPd9qjSBnshCeTwDln286u9H
	JH8dx4PLJZME+8n+Rc0fndO1YOrzKg78d5Ayx0DLhC7/YF3uTHOclDr5v5nHNeuA
	dRaV+te89iXOa4vFlgIVjGRiigASHhhpzWVvjAom1y9iO0Ggxb3o7l2ZPJ9pNQN7
	dTpZzdzTHknio6cRMLS9RxxMH4dhtXAQHNPbo0kSQvLxpduGlM5wVfRM/+wzzOtq
	EihTBmqkSwgFGqnrKBCZ/F/vvwS+X60iR8X85s1dImgKRw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id T4YxNzONE-5X; Sat, 26 Dec 2026 16:02:46 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jxS6s3Tsyzlfq9x;
	Sat, 26 Dec 2026 16:02:45 +0000 (UTC)
Message-ID: <3a971c87-53d5-4d35-b694-ac0147ad5d04@acm.org>
Date: Sat, 26 Dec 2026 08:02:44 -0800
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
Subject: Re: [PATCH 1/4] scsi: ufs: core: hold host_lock for active_uic_cmd
 write
From: Bart Van Assche <bvanassche@acm.org>
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>,
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>,
 Sahitya Tummala <quic_stummala@quicinc.com>,
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>,
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, stable@vger.kernel.org
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
 <20261226-b4-ufs-core-fixes-v1-1-489c59519a1e@linaro.org>
 <c905df5a-6093-481c-8043-d9d7247a9f95@acm.org>
Content-Language: en-US
In-Reply-To: <c905df5a-6093-481c-8043-d9d7247a9f95@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/26/26 7:25 AM, Bart Van Assche wrote:
> Concurrent clock gating code should be serialized via hba->uic_cmd_mutex
> instead of the SCSI host lock.
Please ignore the above - ufshcd_send_uic_cmd() already protects UIC
command submission with ufshcd_hold() and ufshcd_release(). I think
that's sufficient.

Bart.
