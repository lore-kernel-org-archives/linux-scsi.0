Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555949;
	b=XvlmdQspZYtNfHlDUoMQ58G1lzt4R1xrij8lxMQikkaSwYau++XvqWFyvDbfwqvwLH+b
	 dvy+hEisGWF+zg9UOxQS0J2zYhlzzpAR8KyFXXJS6+EDj1nLkb8IwaKSKEtgfM6xoX6d9
	 RAM/jBcHdrQSdTxh1uXqqwDbdLGyPPwsBXd2j9VV7NCvkkwKqgGx8eOuRs2cJ/Ghsu6VX
	 LXxm3F4pn3OOvj2vjvGd6vWYx1g2cXnCDLfj5HkSeqQhpSEdJsJwvNlc+2upN2wEedNo/
	 0kdX0OAX62Z4SsqJWj3+t0f0Or4/Ro3GCqQmH5+4zZNAvooSMFh+YX1r5XKdOzaMLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eG6Ffb9U+cEVB1Zp1VfBQu8OfKM3xXYA/S4yK+iRIyw=;
	b=lz55KsY5u0cVSNtWXtq9KlbHQ2sNHULA64HylXuWPoMP+yc4EwnrVJ88GO93ak6Z+Re8
	 copOlOfnHe+GHV6vcQTlM72wnpHox8AOw3tM7fDFPmpQzJXsiOcU5dHeg33YzOGHuYT7k
	 M07MoocryqT8xobdE6aXTn5SK4wpXRudS+qI1mFA8av+ociz12+CQ7F6L4UFc8/Li6NOH
	 dj16xEV2YyAdgVcoag9iJnyemXvit7gfHbhfQHIZJmcXhrwpttQ+eBh5inlf4cLFYcMhR
	 X1/MW8Zra6WEnYpuitf3rgYhf+dnz/0X21RSW6s1YxmrQlO74o6FnjJzyk/WBDu/ZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="hAGsB8/8";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9B0606A31D;
	Fri, 18 Dec 2026 01:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hAGsB8/8
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jr8bV45jzz1XMG49;
	Fri, 18 Dec 2026 01:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797555937; x=1800147938; bh=eG6Ffb9U+cEVB1Zp1VfBQu8O
	fKM3xXYA/S4yK+iRIyw=; b=hAGsB8/8ktC8PWSV8nVYqEbgj/YVlzbJFERC/sT6
	yEI49I8Lw+BVidrv9ghlha24HcdK8Rmt/WmETuFhdC7O7MmGWldBNakp2c/163Pb
	QefrxxnvOSihd253R6phaKrlGBRMpwz69T18/LT8jaiM7Q0xMhIywWZCm/mC9v4r
	iaMGle2jQwr6Sxcu9Gr3EefVgAkSE2fAZERQxo6hzLKRac2/0u+yMeBW5hoyBiBo
	f+3IZTzdxeysvMIkN1yUHiF3mL2YqhTMB97epYWP2vzFoM9tktGtUxH4s4FVGJCM
	OK5ttSe+BbqyZYgyuHG7PLg8bc97pN6c/5nEGjl3+l2+mQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id MFp5jAaUiBdl; Fri, 18 Dec 2026 01:05:37 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jr8bN6ly8z1XLwXT;
	Fri, 18 Dec 2026 01:05:36 +0000 (UTC)
Message-ID: <fac7abf2-9509-4138-b934-1ab7af4cea5b@acm.org>
Date: Thu, 17 Dec 2026 17:05:34 -0800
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
Subject: Re: [PATCH v2 0/4] block: move block IO controls from fs.h to blkpg.h
To: Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 Doug Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, David Howells <dhowells@redhat.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-trace-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
References: <20261217235100.1583480-1-rdunlap@infradead.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261217235100.1583480-1-rdunlap@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 3:50 PM, Randy Dunlap wrote:
 > David Howells write in 2012 in fs.h:
 >   probably all these _IO(0x12,*) ioctls should be moved to blkpg.h.
 >
 > Do that and add the blkpg.h header to the (3) files that need it.
 > Update ioctl-number.rst to match the new location.

Hi Randy,

I don't think blkpg.h is the right header file for these ioctls.

That comment actually predates git history (it was already in
include/linux/fs.h in 2002; commit 607ca46e97a1 only moved the existing
lines during the scripted UAPI split), back when blkpg.h was the only
block UAPI header. Today blkpg.h is specifically for BLKPG partition
table manipulation, while newer 0x12 ioctls live in dedicated headers
(blkzoned.h, blk-crypto.h, blkdev.h) and blktrace structs live in
blktrace_api.h. Moving generic block ioctls (BLKFLSBUF, BLKGETSIZE64,
BLKDISCARD, BLKGETDISKSEQ, etc.) and blktrace ioctls (BLKTRACESETUP*)
into blkpg.h means non-partition code like mtip32xx.c, blktrace.c, and
sg.c has to include <linux/blkpg.h>, and userspace <linux/fs.h> still
has to include the new location anyway.

If these are moved out of uapi/linux/fs.h at all, moving them into a
dedicated header (as was done for fscrypt.h and mount.h) avoids pulling
unrelated BLKPG definitions into <linux/fs.h> and avoids adding new
<sys/mount.h> macro collisions to <linux/blkpg.h>.

Also, please Cc linux-api@vger.kernel.org on changes to
include/uapi/linux/fs.h as requested at the top of that file.

Thanks,

Bart.
