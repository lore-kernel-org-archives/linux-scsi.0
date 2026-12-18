Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556046;
	b=QygFDwjZIxStEbqSCy2SXY7FUrWMPu608XhNbj/gibmt10IxaLWSrQN2xEJrHvvHTgQj
	 /EB1zO+k51I/baxMryARv5Ir/EFwC5H+9Bi8lHzzST2/ripeNqHmo8l3sj6Rwe4h53KMv
	 +cuhYcKWXEbyu2YNIxxQbdI/wq5IaGCUwBKlHRb3WKExfZYdxK7xD1j5qTYdcqgL506aI
	 kHjVN2R7xenkeg8Wgm18T51hSeI6RLvlwElF2uPLKyLFnB8SPgLyPAYfxdgOyXHqj0e7J
	 ebm1tKlNKgItycsRH9wESy0uoYgbuwbjzbH9Hs0miL/bctfuNmdvR/dZa/QY7jhskJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2CYzC8apzqheEL7EABtbExzmbh6OUnJob3DylnRjV8c=;
	b=rLVjTCsgY7+1KIWRIW5pQ5G8PVhLDYZJa14OBsqaLeoV0N46KmXbsytkE9DdEIo24trC
	 9eM0Enp63PPiB7vDgoeH3EpA91Vz2bI6CHGmnJBUmrlNxqlds/enOaBFb7qCUK0244ppV
	 ZIyW/ra4/56axjJcyuI0/i3U+12dOvQWR3jLxAUJitvLs+N3Nh6WbRV7jGDlxS7C4tB19
	 DLeV6JWMf1rv2dOanOKdTEWmic1Nt4GoEMWxgnRqh6Eo6M3qvMYtpB5bN5rOxLhocvViG
	 u9IGpqLzTTo01lqk84Sbepuktcc/4OK6LM3qXGCQDq4reRY6+fH0zRC7fMCpmO+kJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vUYasId3;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95202606A31D;
	Fri, 18 Dec 2026 01:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95202606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vUYasId3
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr8dM2DCpzlfpMf;
	Fri, 18 Dec 2026 01:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797556032; x=1800148033; bh=2CYzC8apzqheEL7EABtbExzm
	bh6OUnJob3DylnRjV8c=; b=vUYasId3j80xboeWkxSZ2zF29N8/iKZ67aL50UTg
	XEEY1Not232o6itUg+JM+OSytD0uVqpnYAkYK5oEoaeer/afbqTWG8kaODQClQNQ
	TnhyAk3sGRkodYG/UCqMhifqN+UUcmz5+Zg6XMYhR/NMKe7Z5DEj45qpLMX0CPM/
	TIS5RtE5kxWqbFxgezeosDHgUjc4ZNpUoy3JDFLl5nO7HN5sW378EC7kPtq7YEfK
	1e1fqoMWknC9PPcXI+JVAsH4f+NaRDjs66hIbSL7m2IPjLTRDODxsboITJbajX2i
	lOQR+v+16giVo+I8oO3kcqbL8fsQNdxxN8odnCg2TiB2ow==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id d4AAEfOZSFX5; Fri, 18 Dec 2026 01:07:12 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr8dC3s72zlfvpw;
	Fri, 18 Dec 2026 01:07:11 +0000 (UTC)
Message-ID: <74c9669f-9bb7-46ab-a5af-ff8d8c2aaf4c@acm.org>
Date: Thu, 17 Dec 2026 17:07:09 -0800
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
Subject: Re: [PATCH v2 4/4] block: move block IO controls from fs.h to blkpg.h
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
 <20261217235100.1583480-5-rdunlap@infradead.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261217235100.1583480-5-rdunlap@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 3:51 PM, Randy Dunlap wrote:
 > David wrote in 2012 in fs.h
 > (607ca46e97a1 ("UAPI: (Scripted) Disintegrate include/linux")):
 >   probably all these _IO(0x12,*) ioctls should be moved to blkpg.h.

That comment wasn't written by David in 2012 -- 607ca46e97a1 was a
scripted UAPI split that moved pre-existing code from include/linux/fs.h.
The comment was already present in 7a2deb329241 ("Import changeset",
2002).

 > --- linux-next-20261209.orig/include/uapi/linux/blkpg.h
 > +++ linux-next-20261209/include/uapi/linux/blkpg.h
 > @@ -4,9 +4,52 @@
 >
 >  #include <linux/compiler.h>
 >  #include <linux/ioctl.h>
 > +#include <linux/types.h>
 >
 > +#define BLKROSET   _IO(0x12,93)	/* set device read-only (0 = 
read-write) */
 > +#define BLKROGET   _IO(0x12,94)	/* get read-only status (0 = 
read_write) */
 > +#define BLKRRPART  _IO(0x12,95)	/* re-read partition table */
 > +#define BLKGETSIZE _IO(0x12,96)	/* return device size /512 (long 
*arg) */
 > +#define BLKFLSBUF  _IO(0x12,97)	/* flush buffer cache */
 > +#define BLKRASET   _IO(0x12,98)	/* set read ahead for block device */
 > +#define BLKRAGET   _IO(0x12,99)	/* get current read ahead setting */

Moving these into blkpg.h introduces new macro redefinition warnings for
userspace code that includes <sys/mount.h> before <linux/blkpg.h> with
-I or -Wsystem-headers. Previously <linux/blkpg.h> had no overlap with
glibc's <sys/mount.h>, whereas glibc defines BLKROSET..BLKRAGET with a
space after the comma (_IO(0x12, 93)), causing GCC and Clang to warn on
all 7 macros. (Note that glibc has no space after the comma for
BLKFRASET..BLKGETSIZE64, so adding spaces uniformly would shift the
mismatch to those macros instead.)

 > +#define BLKBSZGET  _IOR(0x12,112,size_t)
 > +#define BLKBSZSET  _IOW(0x12,113,size_t)
 > +#define BLKGETSIZE64 _IOR(0x12,114,size_t)	/* return device size in 
bytes (u64 *arg) */
 > +#define BLKTRACESETUP _IOWR(0x12,115,struct blk_user_trace_setup)

Also note that while adding <linux/types.h> covers __u64 for
BLKGETDISKSEQ, <linux/blkpg.h> still isn't self-contained in userspace
for BLKBSZGET/BLKBSZSET/BLKGETSIZE64 (which expand to size_t) or
BLKTRACESETUP/BLKTRACESETUP2 (which reference structs from
<linux/blktrace_api.h>). That was already true in fs.h, of course, but
is worth keeping in mind if userspace is encouraged to include blkpg.h
directly.

 > --- linux-next-20261209.orig/include/uapi/linux/fs.h
 > +++ linux-next-20261209/include/uapi/linux/fs.h
 > @@ -14,6 +14,7 @@
 >  #include <linux/ioctl.h>
 >  #include <linux/types.h>
 >  #ifndef __KERNEL__
 > +#include <linux/blkpg.h>
 >  #include <linux/fscrypt.h>
 >  #endif

Unlike the earlier fscrypt.h and mount.h splits -- which moved symbols
into brand-new headers so <linux/fs.h> exposed the exact same set of
definitions to userspace -- including <linux/blkpg.h> here exposes
BLKPG, BLKPG_*, struct blkpg_ioctl_arg, and struct blkpg_partition to
every userspace consumer of <linux/fs.h> (and transitively io_uring.h,
aio_abi.h, btrfs.h, ext4.h, etc.).

In particular, struct blkpg_partition uses raw `long long` rather than
__s64, which introduces new -Wlong-long warnings for userspace builds
compiling <linux/fs.h> with -std=c90 -Wpedantic or -std=c++98 -Wpedantic.

Finally, if the block ioctls do move out of fs.h, please also update the
comment in include/uapi/linux/blk-crypto.h:

   /*
    * These ioctls share the block device ioctl space; see uapi/linux/fs.h.

Thanks,

Bart.
