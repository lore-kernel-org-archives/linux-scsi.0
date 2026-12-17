Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509274;
	b=sgDLcpcEjmRz1H+7nDPUVhBipY46nwMiz0hZsNyBr9LhLUOdcWyQz9HyHwFcgMWKoNZH
	 BA7umrflESLOuacet0ycfD6YQZwA4jJKiruwo975u2UK6lmAmw3iTQQc8ERjueMFql8MR
	 c2oporBbdBYwEmy/od4lJnflul9npPUTiBs3BhHXWaPE1CA8jtTHCgEKz8jC3uPWn5ZHK
	 SpuBeyvM3QAGBHM9K6Rt439CE3giwDalFp5k+cddWqZy5qKEDhveOWGZIvrvWDuOkMXKB
	 ADCzNLekahkbogw51S6NAp36RQ9wdCMwnrCVTMxw6zgu3FR5oWcqHvBvYtm0FX8yE2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
	b=GGhGGL2XqMH6TXFYVPn421PZjWa0LW20yT/zN52CDrpktxcRTtdtGYHo3ZihzoyZfmjW
	 6hGZJGVUwa3UmccF20Q5b7b2QwzaiBDeFPv4kLYZrb2clDg9KQ/kI9f5l7fzkWjhAgRHc
	 EWacTQkDuRJOrJcOBhvfcGWD3rBYOhaaiZH0vw7zNA4hsX7n/++CKG/812eVXF3Kq4Upf
	 hI4rehJtZJm9kD+IQz9GD3p2hjsKkTm8hnZjnobfE86ObTT/S0UkvhYGSBvns3+/B7GtX
	 cnc+zwvqxYsEt7NLYaWXEM+UdgP6fjzwI90oiEb8fckNxmlFSigxUgRxHjCJKLsT0Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hbZjvKOT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA7B606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 12:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hbZjvKOT
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so10802a12.1
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 04:07:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797509272; cv=none;
        d=google.com; s=arc-20260327;
        b=lvrm5ZU9OVZqxGHijaoE3h2SRVKJOfkTekfRbSB9PJw3WawL4q36Av8pn9IYgaO2G9
         nO49OrkgmoObgKCfAON7BWQCR0tghkQkcqxbWWuds6Lz8/yT6PH28TG+fKxFyIseCkDb
         J7f/5PHueIL4n3JRdsGMRNsQZISLYS3wsxYWIO6AuEwFnObkWsJazbGW+oCed6Imq1dn
         rQ6Gyniyyxj4+KmKoaPm7iCUQ4JEnWUShJpBoLdkLVi5xe3lCW0N0FI4H0I2LFjY6E66
         h9kUIVwOhvKXa4JLAKxoi23hdIslZ3fkcFm40NmmguIOquEitaO17bHs42rBo2EzzLlA
         jmcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=YXw5UFnVce2X3oPsGzw+TafYt0IiS2T+N7a1dlhsU1alw+2N78Bnhf2hOADsH6sZRC
         TkVWBU2oaAClEgEDQrZlTYx2Civjhjp1NRD91GG+x3gZwBNx0wk394Vr1DXCG/2B3kwJ
         7Uj8+MeSherOzm9leludDYw21YqSQ1uwWksXhcW8BTk4vU3TWqXhyDY390jHjTnJ25F4
         Lg16Xjp2Xs0uoK2cnq4/FiY4YUipbHVeTz3j945eTXRY5nFS+yxM0LhrYh4fWvX6k0NQ
         iDnN5WGNuS1NtZp5/NkPCjMYFuzY0Z9YF/vVFoTnJUZBPX5/WwLCgHGVaEJefhA6O9Dm
         wzyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797509272; x=1798114072; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
        b=hbZjvKOTtC957/buB4QJmARgHfSxrcZKBNWAXzOjFpz7hWHUbi7PTCo6KSYqA8YGyX
         vLdAQi7OnEQPiestvXdGuZWIPUlEWcBxYo5nJ6Yz8/VDKPc8slt7GclRsKjjhOkOiuiF
         yk0hplzlENSNzbE8YgEB3AfWV5I9oOE6/NOcvNRNkj0kERUFLawUaBwZzkKPAy+z7EyG
         9XxDJBdQa6hbIfWRKBRqWUVz0HtHLR4vWs8sgfa3vUbQYGrHHSZhpJNsiBTtuFrv8QGp
         XC0N6hHqTKPZ9OMsFAXNCPsyXe51YFKiKwJngzLIEIgm8mgLEHyhe6TYvm/6kMdGECik
         G0lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509272; x=1798114072;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
        b=b9H8Vruiyv9cG6wRPKCocTQn1FY9uBgax1Y0kb/1nu9+nZkTN3HCnXA/Y9c3v47nsv
         /DGYRJTncL94ptmjXa1HRcJSRgjQ71y4R1q1EX+H4ZtMXt9pf3lX2JIGGXR778DWyoYX
         MF1nONwSOjGadoFOE+iX8dtO4pkveiRqKcWJgHUVRnwALAqGs4uQ/2vnAr7dNInmzU2A
         PcoN4Q0ieOwLYuXjXmMP6yZaAMNgEGPzKQ5F2Dtr+3R5QgqewH0VaySRAm++AChQkeXZ
         RXJ3rY1yIg36LYdUEM2KlYGeSwypZHG2Ef3fbKPzX9cCJuzXXLhph1VSFmlt3VNbEdRe
         KzbA==
X-Gm-Message-State: AB4q+uH1H/pFeHV0HnjodPEZYW3TQWAP+S59u6oNNfD5HzvejqPOk1d0
	LY40b+IpuVBHe4xkx2NlIECt/e8BQlRtSPOo5amxrctDDKjnklq8mJpEGmCVk6j810wZVblJJsK
	BhhZXMT+UmuwWm0ahd9t8XArLhpKisMPbgXsEKU/h
X-Gm-Gg: AZFdTZcHdS7lSsJ6URvGyX3iilPeFq7/CPvBXQQ/oZyLBm8ccv6nwFRRwZfME9w+4mS
	hXr62cQgl5zWVI9m8i6dx+O67EHUokP3aEsY9gWY+6KTQyMszQUOj+KMpbB4Np3TtwGDeY3hygl
	IYXMNI1AQkAcwVUnruQeuAmprn56Ek2na8V3tscm2mcX4La74QIyjWTnEDU86jeVmX8HzuJUYFP
	J6peR9k8vywp6HiwB/d+Zm824WnDkNqKs6megsxpk9jaoqDONBQUfJ14Y8aFlMgx3fvjTArdPQX
	O/SP2suZcIUH7S6PdXbVEDO/uSmk3Vsm75Kejk4NvpVioDlbThvaxEZNingFIQuxHgBTwuzF16p
	9xLZJ83uT1uUa02FfV/ZdL6XKzp+e7xKtQCcrqyuQ5li5EIALotbz8Wa8IA==
X-Received: by 2002:a05:6402:249a:b0:6bc:c273:dbf7 with SMTP id
 4fb4d7f45d1cf-6cae5a51804mr61361a12.33.1797509271503; Thu, 17 Dec 2026
 04:07:51 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com> <1a9a5c3e1601decaab5c8d9e30fa823f98fae8ae.1797408126.git.powenkao@google.com>
 <sashiko-outbox-274846@kernel.org>
In-Reply-To: <sashiko-outbox-274846@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Thu, 17 Dec 2026 20:07:39 +0800
X-Gm-Features: Aa3M54pnJ04q90hVpEmjdoVS5A85eJ9IbYcrkRVfcTd6TrjPmWa9Gr-vk_z8wwI
Message-ID: <CA+=0d2YZPauCuZ0LLRMFH_kksWYYzZXQ9YkKu31m0Kn0EmzmCg@mail.gmail.com>
Subject: Re: [PATCH 2/5] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA
 is disabled
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 2026-12-17 at 17:01 +0800, sashiko-bot@kernel.org wrote:
> - [Medium] ufs: ufshcd_mcq_compl_pending_transfer() misses disabled MCQ
>   queues

That HCE == 1 gap after a failed link startup is pre-existing. I wanted
to keep this patch focused on the HCE == 0 case; checking whether MCQ
queues are actually enabled can be a separate patch if reviewers want
it.
