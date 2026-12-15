Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360229;
	b=rXZSzPYFObg5Qhd5vko5WqZxwo8wGVZBg6OTx66ZlySA7AmmAGP7JxhZm3m+VYps+f9C
	 CtTjF9blX8G6LJR2spBARev0cCi0Q00wdgJQIiIH/1S5vp2QI1RtGdHrqu8Ai5nEwX2pG
	 a340ABhSH7mzaUvEal+r1AyZ4N0PyQcsBKpeTvhM1ZKu+RHV4kLgggsvEXgKTe56S4z+L
	 3fkbvHrg5JT8U55kVuiLPKXXtks4xoU22jGJr2GS5BBmbKSRsbXP7SNyiObIY+fjhUW7W
	 TnK4vFSQIJvTwMe6uO0w1OJv7yEz31ORCNJ+HdV2YZY6Z/ZwKqNHZyxJL6hhQ4UKrqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MMpQDA+uHYXtGipSgR4fWQG4tlvENcXM4VtO3UnK7xY=;
	b=wcZJE83brlxYDBWXeBCvXKq8bzmCqw/4vWTrhkZigjLvtuMuA0GsLldpmK5vfR8ML4EB
	 qFdmFN0spU5MF31EKtIDOOugd7IgfyRINN37R6Vw/jLg4DDjwn1jIIg6N7eNa+BBLcTnw
	 0I1wyhEGpUTejNeRVjAqSMNs3EErlsPr2FWpZQvAPrBtOr8bJ75qDQ9sV1LArUtKI/PKj
	 tK2xkGxPsup+XMQMMaKD3evPlTAdWaKjtdt5astQIIuKEiiQ5Ta7DjIYHhdBMNHEkKEZ5
	 soc5hLolLvF94ixmZi85fcrdspIyx+LaIDAGgRaDaNmsgtvs0iYAYN6FDn2JEiXw5Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Dv8VlclF;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB0D606A31D;
	Tue, 15 Dec 2026 18:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Dv8VlclF
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpmCm4c4fzlfcp9;
	Tue, 15 Dec 2026 18:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797360227; x=1799952228; bh=MMpQDA+uHYXtGipSgR4fWQG4
	tlvENcXM4VtO3UnK7xY=; b=Dv8VlclF4TnLw3LpyYxJYqUQmXRbEZxCtjOzWXnl
	JxCHNQN7QYprhjhZ1t8HuscLnnCboVCJPXui8CTjUmoUXWBbS/TaxDfJRDmJ7oCn
	xv1Alcbf6sw311X3BV+/p+habfDo3YZ4WSB61LUrGR71L0d0ostlgMGfhiUsE/8d
	zYrlluFV8s3wZqMRgkEsV6E7ZR3+0cALZEF6i2SsRKrOk+p5Lyh7VEODpR68A6iZ
	mMctNKF58194i9sAk4+8VcuClWNaN3QaqHCU8wgT0TXF/udo6xqW0sXDNLNq1HmR
	n2HFwlP86vR5SmEWv9kXInymp3AX1G50tnqtpDVFawWX7g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LirGGdb3jPGx; Tue, 15 Dec 2026 18:43:47 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpmCk5Z9ZzlfcsN;
	Tue, 15 Dec 2026 18:43:46 +0000 (UTC)
Message-ID: <90cb4401-7c45-47ee-b22e-e1360882dea8@acm.org>
Date: Tue, 15 Dec 2026 10:43:45 -0800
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
Subject: Re: [PATCH v2 2/2] scsi: core: skip rcu_barrier() for hosts that
 never ran error handling
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
 <20261215-feat-scsi-host-release-barrier-v2-2-4e18ee0470aa@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v2-2-4e18ee0470aa@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 10:40 PM, Qiliang Yuan wrote:
 > diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
 > index e8361ba655644..9a8ecdf446079 100644
 > --- a/drivers/scsi/hosts.c
 > +++ b/drivers/scsi/hosts.c
 > @@ -356,7 +356,8 @@ static void scsi_host_dev_release(struct device *dev)
 >  	struct device *parent = dev->parent;
 >
 >  	/* Wait for functions invoked through call_rcu(&scmd->rcu, ...) */
 > -	rcu_barrier();
 > +	if (shost->eh_rcu_queued)
 > +		rcu_barrier();

Since this code is modified, please update the comment above to
call_rcu_hurry(&scmd->rcu, ...).

 > diff --git a/include/scsi/scsi_host.h b/include/scsi/scsi_host.h
 > index daaf1247673ff..648874f90c6ba 100644
 > --- a/include/scsi/scsi_host.h
 > +++ b/include/scsi/scsi_host.h
 > @@ -667,6 +667,9 @@ struct Scsi_Host {
 >  	/* Don't resume host in EH */
 >  	bool eh_noresume;
 >
 > +	/* scsi_eh_scmd_add() queued an RCU callback, protected by host_lock */
 > +	bool eh_rcu_queued;
 > +
 >  	unsigned active_mode:2;

Please use __guarded_by() instead of adding the comment "protected by
host_lock".

Otherwise this patch looks good to me.

Thanks,

Bart.
