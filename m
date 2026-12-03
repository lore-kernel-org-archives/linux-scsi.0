Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296267;
	b=pGRPdHhE8QgwuAF+DZgbqZ4hk843pXgywbyufEJQi3jps2bmdT8BVbvS6nMXdzYnSnH/
	 bUh3LS5V4cpjqrZakzLUOy7YhwRgbAdw47wC/ZGiLewph/06UPSS4erCZ9KG7QiSMTmUI
	 K9+Y0A664lSRlqALos4ZQ2mpFjHIK0vezeRvNYx5aOQ1Jx/KLMNCt7WLx7xldqcAh1Kq2
	 kvECKGWcpNS3k9FLX1Fgsc0KaoWt6e8xTrMOxIEaEFKwX4ZoFAcmkn+vmvDw8L9rB1cDF
	 NdWW4NJBnToAFqhUSQdnNy7/cSKHFiw692jWGtaJRMXTA3OarPQ69r06nIiffgIcaTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=o3YuZh1dzqn0Mgw1WHYhabLE9sFexRFQS5nwxxzYuac=;
	b=aPXoNQakTDLMp9brbg9E1iqM60RQEC3BsY4W2vXANpG00KKSGcTboO43LgG3MHy/4xIE
	 XCDxhFSNA/YsPprHiTnoZIi7PL4ZLbcPnDw8b30A6+fm4cWgxgQZN7yHylt2G+MJOTD0I
	 0KB0Jsw4fU19Stq8zPlOuFuBWjsgG6pqWK+emp6nG4KkDhkOjapUPmdxhwYCzxg4IxCKa
	 QJXGx26MpohZ9C5iBQ22rssLCXb5b4UJe0NEay+evqEJ7imv3jAMqrDVaVK/dqJUMEmLX
	 osra2BJxBlhH2OFkxNwFtdXmEb8ZJjL6FtYGayrOpbGZrxnNKMjy64BzwIW2DqJJgNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F+bcqj+f;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DBD606A322
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 11:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DBD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F+bcqj+f
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so958819e87.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 03:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796296265; x=1796901065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o3YuZh1dzqn0Mgw1WHYhabLE9sFexRFQS5nwxxzYuac=;
        b=F+bcqj+fJjuItkWITaXQr/TbrxOkEkzkKzXW5fVrMDjrFf5VI5Pl7SBcdHPgIvgG7I
         qC1KXBxbxsMyDXpxnbQVuLG0HISPAW7Xa8vXyGzL1qdQLUuhxUSAY+hzcVs96W8JXhj6
         rbxiW5sTaDg1InT//RZMlY3FICo5vIptW2MC6vqyyRbL8aE0WMys0xM0zlWUidm5jqv0
         NPb5I+USYN/F7iplU7nav1QrDrKCID6pGfnbNk/M3l5L/wPKQKqpjpSPtRmFSFMpQyrv
         1ijmhazvc0OKcgB9whuPKqjFlm8paQiMgkITWKkMcHNpzZ6LH2GMgDDWew2rbl8MPc4i
         5RKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296265; x=1796901065;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3YuZh1dzqn0Mgw1WHYhabLE9sFexRFQS5nwxxzYuac=;
        b=Hi6Z33ZwFGngpof6B/7vb31LcbYN6eB/j5a8LseVU4kPIdvEg3Fo+BoOXm3v0V1o6F
         dIIMI3mk0m6BWhGy930ghPaEZtPsyXnlWFtHQTw3NkD6aKwWJjNC5HvzFW0d5OBdeFc9
         V8rPfXYLeVsln+NQhAuuK8bnZEjt92Tcydx3t2YYS3KVWZzOrkAz+sWP9gwQgxWlWF8Q
         ifKqFRVUvTPERp9stPCLf5D8vrp9hupI3ER0cwgQqCzFlMWni2sFVB1xmwbxhpL1MqFu
         jQ5d3FHGpsNQi7NL3h2YYPx/YJaV9gVFqyV/wa6dZN9eOdmeXOwQHUObTdoLUatIGygt
         KmSQ==
X-Forwarded-Encrypted: i=1; AL+hErGCxDxsdUnp3QtVBCQMApfRAGv8sFx+RvOu8CUX1zokoe73CJUO/2AZCHwE99EX5rUx0C7PYBkVgQjY@vger.kernel.org
X-Gm-Message-State: APuU4Z9hk0O93PLaCtku7FJUYQWhAeJjmMzTpabhWQqV8relu6OsKkZp
	/Rnx64LOzMXmav7vVfyE2pbyj/7UBoJ6EU93S4s++bmIIxHeCuay1KHiUJG2RjXZBvA=
X-Gm-Gg: AZFdTZe4NX8AYRoCjQyuPwbzVwU+oGCToCxqceXkOHi8VqOccDwaTzhLOz9Gaw/NSUw
	qhctVxzI//7uxQd0xoLtVskjDLltgTAqpYxvQHkufb1Y39C6MUhgpV4NO7ke7ABkuZxU8cu6Wrh
	8KPJpKnrLATYMkQ3BrZmzwcDcYgiv1q2mxdxFTrr3IzYdW+LjoHr/H2/k2+WWViUx4KfCuvhEaO
	stqAIFBX5f47QWSHy/RQq+J9bGeQvArBcTS2e2I8jLIBnTWkPKmFlf7IbUpuY8AGDckEqyTvAb2
	TvF4D6RCJdOELaxqmSPVRJwZx3LDklcOua4IA8kL31SRp+5mHlP5Sni3pY3c9ACUwiE7ZMUDi3D
	OhPf8vC4aE9yLUeGyd8+H1wUCYi7NhZBZLDtbG2rycMBa0+MAKu7rf7fU+ka2vBi/1qUM/KpTUv
	l17QQ5kwo7QcATB8vZ/elqmJUgEP4aD73c+ZTZPJ7Hg2ZPijdV0EsKuVHLAwNkqa5Y3hIkCZAQm
	4EUYvoMMf1oKUYQ2YLY553AlgA33sFI/tUVXHc23jbjc8ZSYzyqYl90z6AhKSZy3oCHN6+I4JwX
	V55RjtVIyD8tKw1G7z+wMRD1VaAYBZXP0H50BrYTdNUtR351KwtPW9Y25Rh23kWCRUvm5viMf6w
	YwP4uYQ==
X-Received: by 2002:a05:6512:608c:b0:5c3:2506:4c1 with SMTP id 2adb3069b0e04-5c37b31a6c3mr412367e87.4.1796296265305;
        Thu, 03 Dec 2026 03:11:05 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff993csm10538470e87.23.2026.12.03.03.11.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:11:05 -0800 (PST)
Message-ID: <b3302204-35a9-409d-925e-ba80af985809@linaro.org>
Date: Thu, 3 Dec 2026 13:11:04 +0200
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
Subject: Re: [PATCH 0/3] scsi: ufs: core: Fix hibern8 and clock gating state
 handling
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Bart Van Assche <bvanassche@acm.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org
References: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 01:51, Vladimir Zapolskiy wrote:
> The UFS core can lose track of the link and clock gating states when a
> W-LUN resume fails or when the host is runtime suspended with an active
> link. On SM8650 this led to a PHY calibration failure on host reset,
> needless UIC errors and stalls of 8 to 11 seconds after every runtime
> suspend.
> 
> The three fixes are independent of each other and can be applied in any
> order:
> * set CLKS_ON when ufshcd_gate_work() keeps the clocks on,
> * enter hibern8 in ufshcd_gate_work() only on an active link,
> * enter hibern8 before ufshcd_suspend() gates the clocks of an active
>    link on hosts with UFSHCD_CAP_HIBERN8_WITH_CLK_GATING.
> 
> The problems were found during the UFS stress testing on SM8650 (runtime
> PM level matrix, LU resets during writes, fatal error injection with
> the W-LUN runtime suspended).

Please discard the whole changeset, as it was reported the problem was
discovered on Qualcomm SM8650 platform, and the proper fix is specific
to the platform:

https://lore.kernel.org/linux-scsi/20261203104315.1658784-1-vladimir.zapolskiy@linaro.org/

-- 
Best wishes,
Vladimir
