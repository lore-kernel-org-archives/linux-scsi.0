Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064659;
	b=NX+sMiypGDB30a7hhY/ITY0SCW2t1BJVJsG0j2egEJuul3Q6LK+CD4LXBNjqFEglzWL/
	 tIKB7JCT9BfpeoKtFKO+1leCJQxNZZfdbF9VIMMVJJiXBxjfkodCKkAlTuhFptA3AJo4N
	 3P0bdS6X53b2vIFLoAV51FQFko7APNt2mHr40ZN16gfjNyYKIsZRuRcTbhdyjjP9Hn/aG
	 cfLgEbOtPomjyK4PntmrEnXnKg2IbjVwDiIUwbBiLM3Ab8mbMLAvxzZOfewUCyTs2Hgj6
	 oRvFrFrzta7GT6jwL+vvX2adNFBEv9YNtv4cupONmMn1W04XTDUutslzqsmfodQy9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EnYGUnsabpPhGFhJjpiYDySpSOQPVR9rT2HyG4SNQpI=;
	b=M21fBJqvFG06sXVZ0c+b1u+AGtlkAyGa14ISICPK8/GehqDHHKv/QqGOaPhXUwLRoeOj
	 Jo/7fnvXEjbTWE1V6L6F9xODJvNB5WypSh9RUBxbZxtHmUw7qzznWvfq+Gjs1/lxCReFC
	 JlI4/BoQkgGgnVfyWgeGyeKS3BxH2xRkTmMlP/uNczMuIiQGcQPWiXwQ3zQFAKMvzFCNk
	 XjKb3g2J8/7Ib5wNMNkWPgfMuASeXc8HvdwyWevm/iqdxzwYk3M23sHg3PTKr9N8TgBll
	 +uwHU5vCuvXPs4oiJrtLZm/bdx0kLzyGDpryCl1AVGEzaSOoz/Upa4+OyiVle9JqByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="CbspnL/r";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79768606A32A;
	Mon, 30 Nov 2026 18:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79768606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CbspnL/r
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jdY4s0Tj4z1XLyhn;
	Mon, 30 Nov 2026 18:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796064651; x=1798656652; bh=EnYGUnsabpPhGFhJjpiYDySp
	SOQPVR9rT2HyG4SNQpI=; b=CbspnL/rKRelU+i8rueQjMolUlQbjESGojao70Ks
	NMB/JV4IK85zyDI3pixgzsHnriZiijBP8iAQ9yT3HokiBwBuldWEjjECQaOzfgtw
	PR5rAEFANCqQVrZmM2soY6dLo8OriFN6RXZaTIq3rM3n8mCxqDMv7R/pNBlvlgXi
	L1UpLNi0Bn/uebVGUfYVvFjDAAXS/i+VcMPvZjdhnfM2uEPUS3Fp+14VS1JWgCTT
	qscZ3WM7Ayjk9VI1aSW68EvkiQWCfWeipodW2pZHzNpFaiM545QrICpkYXSBsbYl
	NGJEuaCXtSDLioFpH71BnUD/22VUoj7pRHragVgOGAHumQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3BHza2mj_-nr; Mon, 30 Nov 2026 18:50:51 +0000 (UTC)
Received: from [IPV6:2401:fa00:80d:9:c95c:25b6:54fe:a8bb] (unknown [104.133.214.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jdY4q0mbvz1XM0ns;
	Mon, 30 Nov 2026 18:50:51 +0000 (UTC)
Message-ID: <b649d1b3-4788-402a-8ca9-5e7febdb8987@acm.org>
Date: Mon, 30 Nov 2026 10:50:50 -0800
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
Subject: Re: [PATCH v4] scsi: core: Clear cmd->flags for terminal queuing
 error
To: John Garry <john.garry@linux.dev>, James.Bottomley@HansenPartnership.com,
 mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, stable@vger.kernel.org
References: <20261130075402.113855-1-john.garry@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261130075402.113855-1-john.garry@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 11:54 PM, John Garry wrote:
> If a request can't be queued in scsi_queue_rq(), then we error out with
> a blk_status_t code. Such a scenario may be the scsi_device has its
> transport offline.
> 
> For BLK_STS_RESOURCE or BLK_STS_DEV_RESOURCE, the request may be requeued
> in the block layer. For other errors, the block layer ends the request and
> so we won't see it again (until recycled).
> 
> Normally when a request completes scmd->flags is cleared in
> scsi_end_request().
> 
> However for the error scenario mentioned above, scsi_end_request() is
> not called and so scmd->flags is not cleared. As such, when the request
> is recycled we see the old value in scmd->flags.
> 
> Fix this issue by clearing scmd->flags in the error scenario mentioned by
> calling scsi_cleanup_rq().
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
