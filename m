Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000200;
	b=bPZB6buQEWwBuHxY38cz/AHS7N/4Nc96q150l65ol+KthPZKwoakpFCH9Me7sY0GluEc
	 xVd/iOtqOKv7untY8CnnT/Bgp79ZSY+8zi/jqVft6VhDc1MT0Ehvo55Rfsw9aYiqoukrm
	 R075KJvHT5vUL60hjyTfJj5pxzJnK/4NK8qVHmD+LTzceBdKv9iL1p+8JqQu4LeqVJqQk
	 VY8yBriiXAmbeZRfkaWG0hBz6xj+yP+Enq8BSrio+n6rh++vpvTCz3ymlAm6KUjk3JgDY
	 HfFb1B3lj/3UBvsD/fwDtgtI1t5RYb4B2II9g2LqdHVE7ySHIHbvytAA7nTJD9HgYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xv6lFMp74OfKVMitZtjyU9sCug+oFpMPCKEI6q+zSVo=;
	b=uYUxxlcCYvbcvArENeKR4iDtoOf+htpZVcDJzFgYKg1wuUaiiFdFfFzYzH/sEzsiVBU7
	 Co9qekniik9v/jbKZClqG0CsuqJJ6CSvo1JFksChuIULh0gLfNz6mUtls08V/b3y2BewF
	 FKH/xuftYvA/UmadrEh62tJ9LTQtr70dfz0ZezELW2jn16aI6d8VXvu2nAYM/yhR9rd63
	 22UIz3dtHXMpSw5GPLRP8g339Hj8muikOhRSJ5qZXdxLzx59MnF7xX0caK+kThcY3Cp3N
	 pDNOlTEsFaIq29mPT0Pj5VmNYns5Nkf2PN6UEjHtanCuOaBwHyrmKgDSQwN3/vHoxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=SGFimzBv;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954C9606A681;
	Wed, 23 Dec 2026 04:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954C9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=SGFimzBv
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jvJtt6lKHzlfvpq;
	Wed, 23 Dec 2026 04:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798000189; x=1800592190; bh=xv6lFMp74OfKVMitZtjyU9sC
	ug+oFpMPCKEI6q+zSVo=; b=SGFimzBvMh3/5e39ojqOlab8JGx0qn9L5w1cKYa2
	RrcjM0yTlkl2u9/aBRcibLAmszg1xekxkV3wjzeu/M4S/2nCwEzbWz4KH91sHQI2
	9H5YHzrvbbZoyLggRAhHK1GlEB2xXu4iBxm2e0DLR5OoEixgZRaykGCKjnaYPu6G
	n9OTdyUIxKIgtuUi6dJYS7xQYZ26LdRsvLAEGK/pLOnLp4nT6Kb2Zu2Yc1yKHiUV
	HZaW4BnSp3ZRYf7vwIGFde3qNCj6ixLcwsaiHhzOuwh+wamv3sre6jDbENdk+gIB
	/4DcwB2uF9g5kXD9OEfVJwFDRsaeywiEz8WM86+y3A684w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id W5oGgnk8FvBb; Wed, 23 Dec 2026 04:29:49 +0000 (UTC)
Received: from [172.16.36.126] (unknown [128.92.140.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jvJth4nXpzlfvpW;
	Wed, 23 Dec 2026 04:29:48 +0000 (UTC)
Message-ID: <344a25bf-ef20-423b-b9dd-4f82a8fb6228@acm.org>
Date: Tue, 22 Dec 2026 20:29:47 -0800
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
Subject: Re: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and
 SCSI boundaries
To: Jaemyung Lee <ldc.jml@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
 lsf-pc@lists.linux-foundation.org, linux-scsi@vger.kernel.org,
 linux-block@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Alim Akhtar <alim.akhtar@samsung.com>, Avri Altman <avri.altman@wdc.com>,
 Bean Huo <beanhuo@iokpp.de>, Hannes Reinecke <hare@suse.de>,
 Jiang Jianjun <jiangjianjun3@huawei.com>,
 Andreas Hindborg <a.hindborg@kernel.org>
References: <2026121929-emboss-arrogance-86d4@gregkh>
 <20261223031622.197626-1-jaemyung.lee@samsung.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261223031622.197626-1-jaemyung.lee@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 7:16 PM, Jaemyung Lee wrote:
> The experience with ub shows how much of SCSI we might end up
> implementing again. Even a successful transition can take years.
> The old IDE driver and libata supported many of the same PATA devices
> for over a decade.

Why to reimplement the SCSI core? An important goal of the Linux kernel
as a project is *not* to duplicate code. Is the above perhaps a proposal
to duplicate the SCSI core into every SCSI driver? That doesn't make
sense to me.

> Given that cost, shouldn't we start assessing now whether such a
> transition will be necessary?

I think we should preserve the UFS driver user space ABI. I haven't seen
a good reason yet in this e-mail thread why to modify that ABI.

> On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
> In the original RUFS RFC thread [1], Bart Van Assche wrote:
>> Huh? As long as I was attending JEDEC meetings I insisted on using
>> commands already standardized by T10 and *not* introducing new commands.
>>
>> I do not want to give UFS vendors the freedom to introduce new commands
>> without coordinating with a standards body that has more experience with
>> the introduction of new commands, e.g. T10.
> 
> I fully agree with your concern. Vendors should not be free to introduce
> their own commands without coordination with the relevant standards bodies.
> We should reuse existing T10 commands wherever possible, regardless of
> how the Linux driver is implemented.
> 
> What I would like to discuss is the evolution of the standard itself.
> 
> UFS 4.1, section 11.2, leaves room for UFS Native Commands but defines
> none. I'm not suggesting we implement support for undefined commands.
> Even if JEDEC defines them, that alone wouldn't justify a separate
> Linux driver.
> 
> But as UFS finds more uses beyond mobile devices, I'd hesitate to
> base the long-term design of the Linux UFS driver on the assumption
> that JEDEC and T10 will always evolve in step.
> 
> Given your experience at JEDEC, I'd be interested in your view on
> how much effort it takes to keep the two standards aligned and
> whether that will remain practical in the long term.

My experience at JEDEC is that I haven't seen any good proposals for new
commands in JEDEC. As an example, UFS FBO (File Based Optimization) is
something that has been proposed in JEDEC and that is not supported by
any other type of storage device I know of. However, I think that FBO is
strictly inferior to ZBC (Zoned Block Commands), ZNS (Zoned Namespaces)
and FDP (Flexible Data Placement).

Additionally, introducing new storage commands is only a small part of
the effort. The much bigger effort is to add support for the new
interface in the block layer and the more than 50 filesystems supported
by the Linux kernel. Adding support for a major new interface (e.g. ZBC,
ZNS or FDP) to Linux kernel filesystems is such a huge effort that it
may not be worth it to deviate from the traditional, zoned or FDP
approaches.

> These are reasonable solutions to real problems. But keeping UFS
> under SCSI has a maintenance cost too. As UFS evolves, how far
> should we keep extending the SCSI core to accommodate it? Is that
> the best long-term approach for both UFS and SCSI?

Hmm ... why would the SCSI core have to be modified if UFS evolves? If
UFS devices only accept SCSI commands, no changes in the SCSI core
should be needed, isn't it?

> If we eventually do need a separate driver, how much harder will
> the transition be if we wait until then to start evaluating it?
> 
> I'd like to look at that question now, together with the people who
> have built and maintained UFS and SCSI. If we can address these
> issues within SCSI without adding unnecessary complexity to either
> subsystem, I'd be happy to work in that direction. If we agree that
> a transition is needed, I'm prepared to do my share of the
> development, testing and long-term maintenance.
> 
> Would you be open to broadening the LSF/MM/BPF discussion along those
> lines? I realize this may mean rewriting the proposal, and I'd be
> happy to do that.
I think the above questions are the wrong questions. The question that
should be raised is whether anyone can come up with a new block device
interface that is interesting enough to convince filesystem developers
to spend 10 years to implement that new interface. I think 10 years is
about how long it took between the introduction of ZBC / ZNS and mature
support in multiple Linux kernel filesystems.

A proposal for a new block device interface that supports NAND devices
better than the ZBC, ZNS and FDP standards would be a very interesting
topic for the LSF/MM/BPF summit in my opinion. Creating a new UFS driver
in which the SCSI core is included and that breaks the UFS user space
ABI is probably something nobody outside your employer is enthusiast
about.

Bart.
