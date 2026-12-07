Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659607;
	b=Lr/S+QUYfzRq1H6CIN+k+ycZy5D13kXs1Gu2h6tMeYA4eP1KznsVwapyLHGuKWrSLIo3
	 4APbjMMsBTfeHGJeNQB2NpeLzzKon0NFvH905yeQAmk5K8N2ty9KzQd8TlRg7eOJukLGR
	 /0HlthlMlktge3lfkQjySSu1MDcipReroEo+utYv03//vyKulwcFsfJLtl8Ixxu47EXZ9
	 comtDX2i1rIOtnWUOYysojqNpTj2cKoAx+RjQTg+Dk5AkdjbtzNpgKc9Bp/OJq9VqrZow
	 9ZZRwDv/PHkiKQPRvQEm7fcxDBxcvfQKb0Ya/y2+IbiwZJzJpa4fnx4M3m2Z5VoSA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659607;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=br9IXDEHzDcWKylLjdwMqL0BXyvXVYSYSdJPjWTGgsM=;
	b=A5v4Q2FehQDhUQirLAm4Xyiu1Hj6dS+jKTLQOOIt+degy6A+H7HkdrFkRN6u9iBK1OCJ
	 1HLm7l3ILEMWxNz44dSsIxEvi7EbvnvF1Z+u44zFcCBXai0zZGJnrkeOs96WePGkw6EMz
	 EPF12rqxhX8ZJHg7gIVY+rYA2yncSHaw2/bJlJHG20AzluuDh5P3RzyBpZEoVuK+pCUII
	 gWJc7VoSMmMmSitxMMONaOFxK9bQnR37ZP38ezGrN/y5NOw/Hynu/7sQVoPY8ZPLbgkLw
	 kTeR/LsqBUXEDgFZAL8Vty3QDN5Q4HxTt8Kh/cxaSZb733bJGKLfGiZRIXog9qcbC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=Eplf9U0b;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m5TvoQGj;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC92606A31F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 16:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=Eplf9U0b;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m5TvoQGj
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 8198DEC02D3
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 11:06:46 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 11:06:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796659601;
	 x=1796746001; bh=br9IXDEHzDcWKylLjdwMqL0BXyvXVYSYSdJPjWTGgsM=; b=
	Eplf9U0bxZdEQ9Kj8yTAySF7h14GtWkCeSzlfwI8c5UAVNTSkHoU0C4RcxHw6Cq6
	vy3T5gDjUkdUq9HQOXTKOr0cX54J01SDgRoxmI3TEkvxe/+UPknD5gFXJeuLm8Xa
	j0djEHTPhGdi6sbR7jbEHDMY5euTdaip4dAexEY7Hv2XkdYk5J+BvZbS6gwsh5cd
	Z7zKmtr0SN7onFUD2qHOO8ngHMhgb78CozdQpcKn2I8sJtrq7kQxkENbhU8UVYdB
	OPQ4TiIn3JBj7jchSisUP3xwJwkJ5wN1pSlnpNIol2P2eOvIzqr0ayEU/zewhOnR
	3kBzd/P9AxiTQUCS89TTvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796659601; x=
	1796746001; bh=br9IXDEHzDcWKylLjdwMqL0BXyvXVYSYSdJPjWTGgsM=; b=m
	5TvoQGjyV+8SH9WwtY9pI8WU8hSzHn6XN9Emsgrf5E4GOZklONNegPzb3bObNJ30
	83stHo+TZbOZijEOAspkx11x7XHd8fZc+emkInwcJCu8o9hbEoRoq2y3k+YhQIGO
	aK+MwdNTuofmepsibT0WzuLTDiKjw6DfIRv6lHqyxGHrzcGGkKOysHtwf3CRDFcn
	yW23td0igbhEs+mjfzN4J0+WJ+GRSJUEk02m8nGTVmG8cRI/cubfttFivOuW6HFK
	enHdb6Oo9lecQ8o/uWE9erMEtPRvveD1MNtkARjYJxGnj15WXwSOGJzjYhw+t/7C
	ia9wZl4g2IQI8WqeBff8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796659601; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXNjc2lAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:Gizvnscz5YVirpMqbEpC5OUscquXCt8o7VSBEhkOZ1FBD6h
	JORbDziWy9Mn7qHWnSqcSQNmJpiy4H/7nUpPMe9z63cx6CiEWV6ciB8VIMKxIgUs
	KriG+BZdGx16bANYAD+kUNfF1kvLL6PDpU+v8K9SV0oGZJXzOePjg8h7q8t+PNyg
	s9fbrIEarkjVCttiokVCuiUIcdUbjkZRIu4wlQIzidgyy8P7DLKegzF/eH1hhcLH
	iDBe0WeV4VGz8IINGuyfURIn5Hqrxop0iwVzs/N+vNVzWGs3hKk2euJqJCrzd/zs
	sQFq0rwqBbUEaTXrQ+yvEToP2Z81i1Q/vo9XpWg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CsRO6USzNEmzJf3VTGZIr6Ib7VXEvXoYwfdQslWvDn8=:FzIu/mwA0DFykOHrADKRRqsFUgdRE+6wEtKQ/ZO1BNM=;
X-ME-Sender: <xms:jdkWa65KthUc2SKpeAWzhvPIX4eh0sod89JwGF3wlVELPM5cOkHb9A>
    <xme:jdkWa-vzrJ2ACt35xwPAEVnMNgw6AKjAWBSFXrKwdf02CvfUou4LC2-u9in2ZsDAX
    94e2Npn-KizQN1_4doDt7RpPF8Z2dCQbZXfMrSIL1B23_OONmafgxFd>
X-ME-Proxy-Cause: dmFkZTFCQnhe8JR6UIgqrl00HLHp925O76U5nPNxDMPrYddVlU8pR5yTgu9YelJEnthyWb
    N0+BQXGPvqjRSm5D12gWFMIpdtjUT/OJ8JJIK/MTdNGQZ4XW17iZMflBBrrCxvVxk2LNhD
    PWzHAGDNU0frs3Wr/1OaXdnkzm15UrFQKYsDRa4lZFQ7tJfKSmF9LNjsG2tcqQruZ0Ylak
    6e9xW5fYFl7X4ctyC12vjztqgCi/vurlOjkXhgzkOl2WvWpCI7VCyOfrhhdoy86piUS6yT
    p4ILoPU1C/MOCrbq9DTJOAcuh+O9opQurMZq0C0ATQPX6ZkuEQVs9FIKih7D4k4jY07Skt
    fT3L8TcyoYd7xO8R6VhNSFSnjGXjx0zDi+360D04MpzbH+T11QY2rBTWuTVpFV7BD9sKfD
    MYM9VKw+hS8foH8hsN2JOrL7K3yJV8fbcBTF8nIkrm9dFiYRsU0B7K242G3D/l+LD3FcH8
    qA7M0Qpwbe0/cheXbjrMlc+Y3L40tQAYEZBJR1WdHttbpNg1ytNd1HQJFiCtj/80xZYjWT
    vHBUaGJ0BR6X00ppT9czW16MUjITPm4EGkHOWVnrW5+pOomn/nbKgT5oJQHIZ07Nf5/wJD
    gBH6YUl2gMD6mUIW8WngtUiTMLpEk0hobDsENnb6ZX4sZ7uUZEnmBhjoF01Q
X-ME-Proxy: <xmx:j9kWa20hB-Kc5dkxvikieP8e7pfpeRZ6gj9uRn7oKtTzhweiL27ahQ>
    <xmx:j9kWa_en901pcATWvvgJdNiSftW4-BX_RyWBY-mgMWYHrRO-lFD7kQ>
    <xmx:j9kWa7KP_jleGCmYI3ENSLabFoDgZjzXkkYKUNxx79AAzJcMV1IOAg>
    <xmx:j9kWa1q6AqC1UsOGoyxYlqSeg4tZcwV6ZlMV-iby-pWJQEnvwIar2A>
    <xmx:kdkWayItwpxXQ2oNXbiyBcZhoebPsZS0miEU-G_9yNaVwBkPGh53N_34>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A7FD932A009C; Mon,  7 Dec 2026 11:06:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A1_LEjr0XcJ3
Date: Mon, 07 Dec 2026 17:06:17 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Lee Jones" <lee@kernel.org>,
 "Sathya Prakash" <sathya.prakash@broadcom.com>,
 "Sreekanth Reddy" <sreekanth.reddy@broadcom.com>,
 "Suganath Prabu Subramani" <suganath-prabu.subramani@broadcom.com>,
 "Ranjan Kumar" <ranjan.kumar@broadcom.com>,
 "James E . J . Bottomley" <James.Bottomley@hansenpartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, MPT-FusionLinux.pdl@avagotech.com,
 MPT-FusionLinux.pdl@broadcom.com, linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <12d83ddf-769e-43b5-8970-72ac8508479c@app.fastmail.com>
In-Reply-To: <20261207105742.2643076-6-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
 <20261207105742.2643076-6-lee@kernel.org>
Subject: Re: [PATCH 05/10] scsi: mpt3sas: Advance prp_entry_dma by prp_size in
 _base_build_nvme_prp()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 11:56, Lee Jones wrote:
> Commit d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts") changed
> prp_entry_dma from a __le64 pointer to a scalar dma_addr_t, but left
> prp_entry_dma++ in _base_build_nvme_prp().  Incrementing a scalar
> dma_addr_t advances by 1 byte instead of 8 bytes (prp_size), breaking
> page-boundary detection and producing corrupted PRP list chain pointers
> for multi-page NVMe encapsulated transfers.
>
> Advance prp_entry_dma by prp_size in both increments.

Thanks for fixing this!

Acked-by: Arnd Bergmann <arnd@arndb.de>

> Fixes: d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts")

This was in 2017, I wonder why nobody noticed this so far through
testing. Maybe nothing ever calls ioctl(fd, MPT3COMMAND, ...) any
more?

     Arnd
