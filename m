Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808823;
	b=e6fGk/XHjAVReD+MBemEG0ozf43g4bvaFN5azNZxpBEWqQpH2qajZnd/MEGQdccwBPA4
	 qRQ+Y5YnoQxqRNASX/PlG/qoUuZ/qgiBGsnc9x1CFOtFbBEBF47G0o0vXQ53NyreokOrM
	 4WW/xLTu8FIAFhPS2lbd84cxPrgwDkT5dEutWFe2u+iBmoHmOwZwlyqFmZuRCgfEpTcoj
	 HWSoq5KJQugqiqauRx3EiO/CkkPtzbXxFFn+0MmrHzNnSBvHdIuyPQ2U2z+Jx5PdfvYij
	 74d9PA3KVKwt/ruPH6OLEKuC7dTdPK2DCMqPdb9uF9baeawTxOGhiC7lwHumYTlWBlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808823;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=gMzFcuc9pA1Tiw6+zHmO6wdxS/UpdeBYnHCVKQLOkwM=;
	b=xmE/P1fBPHWdB4FddatrjW3eF4IjSPTnFJyrJC3VM0f/v4UryMDapaKosCV7FdGeCY3t
	 e/PjrJLDw5sTnAEX5z2yHZABAm4+rRQcbfB2jm9DA/9od+AwoUbO6QUVt6F+QhlXUlGPG
	 Rf3Xe/rZ6h1oChwwF5B3y3X08P2WE++Ra31opf3J5QOBSSM0HaoDzpRkQVfv+eWT5loe3
	 NLFG1B9fvl7w1q4kDVBsV1NU5S4fTjULnGJwI4k5ycmFKeGFqUCD6o/ZEXfgy1bY5hMpp
	 IHxDppRI8pT30/vKjt8jq/HVFT7YNBpMKPzUyPh+jyLxtsU1NcLvpy8Wb/b7rwR58Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=k9wOj8HG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rswD6z6M;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eWVmF3hy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qSzYr7tx;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6DB606A31D;
	Wed,  9 Dec 2026 09:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=k9wOj8HG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rswD6z6M;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eWVmF3hy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qSzYr7tx
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D2608226AD;
	Wed,  9 Dec 2026 09:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796808821; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gMzFcuc9pA1Tiw6+zHmO6wdxS/UpdeBYnHCVKQLOkwM=;
	b=k9wOj8HGBS0oZQvk76hv0DYRZGO8ah1nFDao3J7UWM0x+FhpzauucmyFAJf1dc36Z2TDVs
	DvlMseRbcSpaegJsGtjidJEHvt1aD8Zkd5iGKbTemrQ8BaI2VHHHTI0PMhVqGav5YFY/0x
	aMCY6Z9KVwLFeiHr6TjZ6TA+0H7IRYw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796808821;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gMzFcuc9pA1Tiw6+zHmO6wdxS/UpdeBYnHCVKQLOkwM=;
	b=rswD6z6May4VSv4a0lXbb4LhR+VsI7CxVOOaFYbp2CYl5fk9pOrSAm7vOx5BCYGctIlDg8
	E8myr3yRw6nXUKAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=eWVmF3hy;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=qSzYr7tx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796808820; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gMzFcuc9pA1Tiw6+zHmO6wdxS/UpdeBYnHCVKQLOkwM=;
	b=eWVmF3hycCfCFEBrAhtzz90lnOLUPXCqPvXuTJ72Y9CpTZzNvqVABEGJ2aW3azx0K8Mx/c
	CoQ3T5fZ3DIuuZSMSNbS0QRgLT2ull5j+3ZR12jU0PGYWlSBY1fYmEmbumEjUd5FcolL9Y
	phc928KNo4vgWJk1yLCu+PwUhM1ELGE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796808820;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gMzFcuc9pA1Tiw6+zHmO6wdxS/UpdeBYnHCVKQLOkwM=;
	b=qSzYr7txV/t3QJKCDbzeZbPpdmmbmzp2G6cMSmixzs4MP6ajq8jwrHblKlCu3z0yZFfkiY
	TlWvrSe4K9WqL/Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9E040134C6;
	Wed,  9 Dec 2026 09:33:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 8j5mHXQgGWsxUwAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 09 Dec 2026 09:33:40 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 221DCC9F55; Wed, 09 Dec 2026 10:33:40 +0100 (CET)
Date: Wed, 9 Dec 2026 10:33:40 +0100
From: Jan Kara <jack@suse.cz>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	linux-block@vger.kernel.org, Doug Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, "Martin K. Petersen" <mkp@kernel.org>, 
	David Howells <dhowells@redhat.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-trace-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Subject: Re: [PATCH 4/4] block: move block IO controls from fs.h to blkpg.h
Message-ID: <pfsvqoktzjd47z2fc2wxycmax2db3yq4z4xiuafxckjngqt3dw@7hc7ueo6homz>
References: <20261209011104.2861034-1-rdunlap@infradead.org>
 <20261209011104.2861034-5-rdunlap@infradead.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209011104.2861034-5-rdunlap@infradead.org>
X-Rspamd-Queue-Id: D2608226AD
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[infradead.org:email,suse.com:email,suse.cz:dkim,suse.cz:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.01

On Tue 08-12-26 17:11:04, Randy Dunlap wrote:
> David wrote in 2012 in fs.h
> (607ca46e97a1 ("UAPI: (Scripted) Disintegrate include/linux")):
>   probably all these _IO(0x12,*) ioctls should be moved to blkpg.h.
> 
> Move the block IO controls from fs.h to a more appropriate place
> in blkpg.h.
> 
> After this move, I did multiple cross-ARCH builds and found 3 drivers
> that need to include blkpg.h. They are patched separately (prior to
> this patch).
> 
> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>

Makes sense to me although I'm somewhat wondering whether this won't break
some userspace compilation (similarly as it broke some in kernel drivers)?

								Honza

> ---
> Cc: Jens Axboe <axboe@kernel.dk>
> Cc: David Howells <dhowells@redhat.com>
> Cc: linux-block@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> Cc: Alexander Viro <viro@zeniv.linux.org.uk>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Jan Kara <jack@suse.cz>
> 
>  Documentation/userspace-api/ioctl/ioctl-number.rst |    3 
>  include/uapi/linux/blkpg.h                         |   42 +++++++++
>  include/uapi/linux/fs.h                            |   48 -----------
>  3 files changed, 43 insertions(+), 50 deletions(-)
> 
> --- linux-next-20261207.orig/include/uapi/linux/blkpg.h
> +++ linux-next-20261207/include/uapi/linux/blkpg.h
> @@ -5,8 +5,50 @@
>  #include <linux/compiler.h>
>  #include <linux/ioctl.h>
>  
> +#define BLKROSET   _IO(0x12,93)	/* set device read-only (0 = read-write) */
> +#define BLKROGET   _IO(0x12,94)	/* get read-only status (0 = read_write) */
> +#define BLKRRPART  _IO(0x12,95)	/* re-read partition table */
> +#define BLKGETSIZE _IO(0x12,96)	/* return device size /512 (long *arg) */
> +#define BLKFLSBUF  _IO(0x12,97)	/* flush buffer cache */
> +#define BLKRASET   _IO(0x12,98)	/* set read ahead for block device */
> +#define BLKRAGET   _IO(0x12,99)	/* get current read ahead setting */
> +#define BLKFRASET  _IO(0x12,100)/* set filesystem (mm/filemap.c) read-ahead */
> +#define BLKFRAGET  _IO(0x12,101)/* get filesystem (mm/filemap.c) read-ahead */
> +#define BLKSECTSET _IO(0x12,102)/* set max sectors per request (ll_rw_blk.c) */
> +#define BLKSECTGET _IO(0x12,103)/* get max sectors per request (ll_rw_blk.c) */
> +#define BLKSSZGET  _IO(0x12,104)/* get block device sector size */
>  #define BLKPG      _IO(0x12,105)
>  
> +#if 0
> +/* Some people are morons.  Do not use sizeof! */
> +
> +#define BLKELVGET  _IOR(0x12,106,size_t)/* elevator get */
> +#define BLKELVSET  _IOW(0x12,107,size_t)/* elevator set */
> +/* This was here just to show that the number is taken. */
> +#endif
> +/* A jump here: 108-111 have been used for various private purposes. */
> +#define BLKBSZGET  _IOR(0x12,112,size_t)
> +#define BLKBSZSET  _IOW(0x12,113,size_t)
> +#define BLKGETSIZE64 _IOR(0x12,114,size_t)	/* return device size in bytes (u64 *arg) */
> +#define BLKTRACESETUP _IOWR(0x12,115,struct blk_user_trace_setup)
> +#define BLKTRACESTART _IO(0x12,116)
> +#define BLKTRACESTOP _IO(0x12,117)
> +#define BLKTRACETEARDOWN _IO(0x12,118)
> +#define BLKDISCARD _IO(0x12,119)
> +#define BLKIOMIN _IO(0x12,120)
> +#define BLKIOOPT _IO(0x12,121)
> +#define BLKALIGNOFF _IO(0x12,122)
> +#define BLKPBSZGET _IO(0x12,123)
> +#define BLKDISCARDZEROES _IO(0x12,124)
> +#define BLKSECDISCARD _IO(0x12,125)
> +#define BLKROTATIONAL _IO(0x12,126)
> +#define BLKZEROOUT _IO(0x12,127)
> +#define BLKGETDISKSEQ _IOR(0x12,128,__u64)
> +/* 130-136 and 142 are used by zoned block device ioctls (uapi/linux/blkzoned.h) */
> +/* 137-141 are used by blk-crypto ioctls (uapi/linux/blk-crypto.h) */
> +#define BLKTRACESETUP2 _IOWR(0x12, 142, struct blk_user_trace_setup2)
> +/* 143-145 are used by storage element management for zoned block devices. */
> +
>  /* The argument structure */
>  struct blkpg_ioctl_arg {
>          int op;
> --- linux-next-20261207.orig/include/uapi/linux/fs.h
> +++ linux-next-20261207/include/uapi/linux/fs.h
> @@ -272,54 +272,6 @@ struct file_attr {
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
>  #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
>  
> -/* the read-only stuff doesn't really belong here, but any other place is
> -   probably as bad and I don't want to create yet another include file. */
> -
> -#define BLKROSET   _IO(0x12,93)	/* set device read-only (0 = read-write) */
> -#define BLKROGET   _IO(0x12,94)	/* get read-only status (0 = read_write) */
> -#define BLKRRPART  _IO(0x12,95)	/* re-read partition table */
> -#define BLKGETSIZE _IO(0x12,96)	/* return device size /512 (long *arg) */
> -#define BLKFLSBUF  _IO(0x12,97)	/* flush buffer cache */
> -#define BLKRASET   _IO(0x12,98)	/* set read ahead for block device */
> -#define BLKRAGET   _IO(0x12,99)	/* get current read ahead setting */
> -#define BLKFRASET  _IO(0x12,100)/* set filesystem (mm/filemap.c) read-ahead */
> -#define BLKFRAGET  _IO(0x12,101)/* get filesystem (mm/filemap.c) read-ahead */
> -#define BLKSECTSET _IO(0x12,102)/* set max sectors per request (ll_rw_blk.c) */
> -#define BLKSECTGET _IO(0x12,103)/* get max sectors per request (ll_rw_blk.c) */
> -#define BLKSSZGET  _IO(0x12,104)/* get block device sector size */
> -#if 0
> -#define BLKPG      _IO(0x12,105)/* See blkpg.h */
> -
> -/* Some people are morons.  Do not use sizeof! */
> -
> -#define BLKELVGET  _IOR(0x12,106,size_t)/* elevator get */
> -#define BLKELVSET  _IOW(0x12,107,size_t)/* elevator set */
> -/* This was here just to show that the number is taken -
> -   probably all these _IO(0x12,*) ioctls should be moved to blkpg.h. */
> -#endif
> -/* A jump here: 108-111 have been used for various private purposes. */
> -#define BLKBSZGET  _IOR(0x12,112,size_t)
> -#define BLKBSZSET  _IOW(0x12,113,size_t)
> -#define BLKGETSIZE64 _IOR(0x12,114,size_t)	/* return device size in bytes (u64 *arg) */
> -#define BLKTRACESETUP _IOWR(0x12,115,struct blk_user_trace_setup)
> -#define BLKTRACESTART _IO(0x12,116)
> -#define BLKTRACESTOP _IO(0x12,117)
> -#define BLKTRACETEARDOWN _IO(0x12,118)
> -#define BLKDISCARD _IO(0x12,119)
> -#define BLKIOMIN _IO(0x12,120)
> -#define BLKIOOPT _IO(0x12,121)
> -#define BLKALIGNOFF _IO(0x12,122)
> -#define BLKPBSZGET _IO(0x12,123)
> -#define BLKDISCARDZEROES _IO(0x12,124)
> -#define BLKSECDISCARD _IO(0x12,125)
> -#define BLKROTATIONAL _IO(0x12,126)
> -#define BLKZEROOUT _IO(0x12,127)
> -#define BLKGETDISKSEQ _IOR(0x12,128,__u64)
> -/* 130-136 and 142 are used by zoned block device ioctls (uapi/linux/blkzoned.h) */
> -/* 137-141 are used by blk-crypto ioctls (uapi/linux/blk-crypto.h) */
> -#define BLKTRACESETUP2 _IOWR(0x12, 142, struct blk_user_trace_setup2)
> -/* 143-145 are used by storage element management for zoned block devices. */
> -
>  #define BMAP_IOCTL 1		/* obsolete - kept for compatibility */
>  #define FIBMAP	   _IO(0x00,1)	/* bmap access */
>  #define FIGETBSZ   _IO(0x00,2)	/* get the block size used for bmap */
> --- linux-next-20261207.orig/Documentation/userspace-api/ioctl/ioctl-number.rst
> +++ linux-next-20261207/Documentation/userspace-api/ioctl/ioctl-number.rst
> @@ -87,8 +87,7 @@ Code  Seq#    Include File
>  0x10  00-0F  drivers/char/s390/vmcp.h
>  0x10  10-1F  arch/s390/include/uapi/sclp_ctl.h
>  0x10  20-2F  arch/s390/include/uapi/asm/hypfs.h
> -0x12  all    linux/fs.h                                                BLK* ioctls
> -             linux/blkpg.h
> +0x12  all    linux/blkpg.h                                             BLK* ioctls
>               linux/blkzoned.h
>               linux/blk-crypto.h
>               linux/blkdev.h
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
