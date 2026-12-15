Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359910;
	b=R3GKcLGSQBfC3QzWWODMju6wCmNpPuI57E8VOVH9pXk5TpOZo7X8uvOqwYR4T1WdCc13
	 WmWlKqu7x2ouzStH4JKxqMrL+HBQQKseEVJ3IfnsidbwszmKbtrRseBRywbp+0G8JDrK+
	 1zA2KFYLGKkrTxeDz+j+oCozOwIUSiUyTPMf0fu2oKyAVU09v6YPBcPKla5oCKKa41IEu
	 6bxCXjwbqJLQojLDTtEdTVzJQuSjXohjDjPYdC3QWS9OAponf7N3ya1x5F3R4YkJx1sDo
	 jH4uXm2v4ORqTVzcLG6s2WeEfrf2fxuhlePFObUsHUgEpCuNJwxU2SWimAcPCwSs2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m79CuHwYTWBrXfa9VnkGiFxzyikxsYaG7DusEDtg7AQ=;
	b=MkbWDOf6gPojW+4hnQfZqSzJJdfV78Be3XHbownUyOCwIadFzd43dzjd+nFfxUiSay7H
	 OsSowkhEEPQBkFczU2oOaPV02ayhEWjtDavUTNZZiPCaboj/MH9xiXG3fWEHs1kYsugbu
	 07PeQ1pD3u1GyAFpFB5rawlkVNTqk1KLOOP9NCD2tfkWULi4GuT5046q9/oRkd5KvfX+H
	 XP6e8igVhKhCLsSS2rCf59gT1BbNBLMZWs7VTRnrGBRreCg0Rxyw0ENTA1CN4JfiVU4Bp
	 QWmsT8GQVUgEciF6olaEWAihksku4430OC73wwXZsJgoiEll87HJY0uLv4SKCu+OriA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NsQlq0S2;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A804A606A336;
	Tue, 15 Dec 2026 18:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A804A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NsQlq0S2
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpm5W3SmDzlfhPH;
	Tue, 15 Dec 2026 18:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797359902; x=1799951903; bh=m79CuHwYTWBrXfa9VnkGiFxz
	yikxsYaG7DusEDtg7AQ=; b=NsQlq0S2uM1wUFUUZY+UvkeA3zU4MmxUBmIR9nMd
	m3YijzkJeBLvX4Qq0N3/hbD2YXssxdM66rNWi26+SxphC5Ya/t9EnjcfVgXCrGKt
	I0v6gXHft1H7vN0ktc1uRDJitcszPY2GYHxCO2Rdwo0DR6P322VYVx14t9xvAXry
	T2v07d0yZoyqTt/Kx7XpTbCCLM1XsmVZj8Rm8lZ2EA5fgS3XW2rqajSlRyI5Oi8M
	iI/BdEReOlVkKF8gcNXsnV+kjnC/dIk5kUbBBpvSJJ/4HwgEjsxFiQyFmnEvGNqv
	6CLYXTN8SRvS07TpACKGCIaPRrsTUkHEBMf5VS7GS+t1RA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id zxlOQrktis6i; Tue, 15 Dec 2026 18:38:22 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpm5T6NBXzlfvpq;
	Tue, 15 Dec 2026 18:38:21 +0000 (UTC)
Message-ID: <4dff24cb-6de4-42e6-a57b-f6b536bc4a57@acm.org>
Date: Tue, 15 Dec 2026 10:38:20 -0800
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
Subject: Re: [PATCH v2 1/2] scsi: scsi_debug: free error injection entries
 with kfree_rcu()
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
 <20261215-feat-scsi-host-release-barrier-v2-1-4e18ee0470aa@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v2-1-4e18ee0470aa@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 10:40 PM, Qiliang Yuan wrote:
> Removing a device frees its error injection entries with call_rcu(),
> and the callback, sdebug_err_free(), lives in the scsi_debug module
> although all it does is kfree().
> 
> scsi_debug_exit() has no rcu_barrier() of its own. The callbacks are
> only known to have run before the module text goes away because
> releasing each SCSI host currently calls rcu_barrier(), which the SCSI
> core does for its own callbacks.
> 
> Free the entries with kfree_rcu(), which does not call into the module.

Please add:

Fixes: a9996d722b11 ("scsi: scsi_debug: Add interface to manage error 
injection for a single device")

Otherwise this patch looks good to me.

Thanks,

Bart.
