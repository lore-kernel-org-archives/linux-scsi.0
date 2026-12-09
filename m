Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779318;
	b=3h9V1Odp0fogCSQtESk7HnxoBx/q+m//IfUOMz7shPoM3Ud2Gv/W95ETP3hLr59zK30g
	 bQyiLnDixU4BPIViPcf/FtO3PU93rROVQ9+bRvvCUY31q8SJG8BZHqEcXIGVkLjYLSIM/
	 iRQVJoAFMiuRdoJA0IkfLuHIpEx+swaYtdb46ni2hkjV4k7LUPBSB0y3nKcemQFYphP8T
	 +tsPzVGvZtzImDciNWBwqwX6p7KaiYpAJSZai6hjtrvyfUsLfgagSixPXVGp0kbHybTvc
	 x8SP1KoX0hAQLBUaV/tasZJLrA4C7tQHJWRDBE+Bz1E/RDjYTIY4d8bJo9gwKeaMkeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j7eP/rmc5x+fb0z+YImUzKIibcc/QwXeh/bLWgTvR3A=;
	b=y3+vmsiHeAodbCpPz1hzvZtBmWIlgJuifDiYfS7Zal3eAyMkhKjHQsqInRW5GSsVijZL
	 aeWYHa6K8+6du46uSssjrbx2JgdT2/hVtQ/a2vhhHlWn79oVJ9aE4DUxHF6FKZm1PI4fY
	 SqIEL91MCfljubdAb7M9FNxgVq3PxVjkgXG0eCHMNpceBdbJHdXnQNDVaC0yluqpACA8X
	 s+aNWp1cGVO1vpJGfMQc0tMLn6v2Km8oj1V3ddcMkjs++L005sTuhD77VNj6g1yRzk6Z9
	 xuieJdlywlvtSAC2frvmcnexIqvX0y8RpjIUPTp54v7PJq8SxPY4AhFQGtX0sfF4/Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hdt/IuSI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC13E606A31D;
	Wed,  9 Dec 2026 01:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdt/IuSI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2AC1F00936;
	Wed,  9 Dec 2026 01:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779317;
	bh=j7eP/rmc5x+fb0z+YImUzKIibcc/QwXeh/bLWgTvR3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hdt/IuSIQZWDC/6w5twJOH6EWU1v6r+W1kb59pF/qwzFygW2g8zIOAmXRRco7OAux
	 pwICAGyikHo/RHf9Y6ifcGNjWUWU61cn9YfVemzUO4itAFNXGGxVv8UaGtn5qcGb8x
	 vwTPsKGwEJ1RhSAj8ZfZ9rRBrI2YIi3pSGhgnLsaInid3e6wu+PhwqvcfXbNaN0Bnv
	 aNLvnoOgHnNeSmWzkelfQKPZh04UcFkzpwAzDINuJqnsN+1FZkCN+xENIugDIJZ34d
	 QBS9enreoqzvUHTOb7ujcG0agkOlsJfoLgQK5K9JW0uyl82QGGn2oKQe9FTlYnuRg8
	 tGC+omxOuqnpA==
Message-ID: <sashiko-outbox-257792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] block: move block IO controls from fs.h to blkpg.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-scsi@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209011104.2861034-5-rdunlap@infradead.org>
References: <20261209011104.2861034-1-rdunlap@infradead.org>
 <20261209011104.2861034-5-rdunlap@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 01:21:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] block: removing BLK* ioctls from uapi/linux/fs.h breaks
  UAPI compatibility
- [Medium] block: include/uapi/linux/blkpg.h uses __u64 without
  including linux/types.h
--

commit dc5ca666d3129556954c195082c131c175cc28c0
Author: Randy Dunlap <rdunlap@infradead.org>

block: move block IO controls from fs.h to blkpg.h

This commit moves the BLK* ioctl macro definitions from
include/uapi/linux/fs.h to include/uapi/linux/blkpg.h and updates
Documentation/userspace-api/ioctl/ioctl-number.rst accordingly.

> diff --git a/include/uapi/linux/blkpg.h b/include/uapi/linux/blkpg.h
> index d0a64ee97c6df..ef43d56a9eed3 100644
> --- a/include/uapi/linux/blkpg.h
> +++ b/include/uapi/linux/blkpg.h
> @@ -5,8 +5,50 @@
>  #include <linux/compiler.h>
>  #include <linux/ioctl.h>
> =20
> +#define BLKROSET   _IO(0x12,93)	/* set device read-only (0 =3D read-writ=
e) */

[ ... ]

> +#define BLKGETDISKSEQ _IOR(0x12,128,__u64)

[Severity: Medium]
Does include/uapi/linux/blkpg.h need #include <linux/types.h> for
BLKGETDISKSEQ?

scripts/headers_install.sh strips #include <linux/compiler.h>, leaving
only <linux/ioctl.h>, which does not define __u64.  Userspace code
including <linux/blkpg.h> without <linux/types.h> will fail to compile
when expanding BLKGETDISKSEQ, which previously relied on <linux/fs.h>.

[ ... ]

> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index 4f5a3a31a93f2..825f780a50b0a 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -272,54 +272,6 @@ struct file_attr {
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
>  #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
> =20
> -/* the read-only stuff doesn't really belong here, but any other place is
> -   probably as bad and I don't want to create yet another include file. =
*/
> -
> -#define BLKROSET   _IO(0x12,93)	/* set device read-only (0 =3D read-writ=
e) */
> -#define BLKROGET   _IO(0x12,94)	/* get read-only status (0 =3D read_writ=
e) */

[ ... ]

> -#define BLKGETSIZE64 _IOR(0x12,114,size_t)	/* return device size in byte=
s (u64 *arg) */

[ ... ]

> -#define BLKTRACESETUP2 _IOWR(0x12, 142, struct blk_user_trace_setup2)

[Severity: Critical]
Does removing the BLK* ioctl definitions from include/uapi/linux/fs.h
without an #ifndef __KERNEL__ include of <linux/blkpg.h> break userspace
UAPI source compatibility?

Userspace programs relying on <linux/fs.h> for these ioctls will fail to
build against updated kernel headers.  In-tree, backing_file_tgt_init()
in tools/testing/selftests/ublk/common.c gets BLKGETSIZE64 via kublk.h
-> linux/io_uring.h -> linux/fs.h and fails to compile.

Adding an #ifndef __KERNEL__ include of <linux/blkpg.h> in
include/uapi/linux/fs.h, matching the existing includes of
<linux/fscrypt.h> and <linux/mount.h>, would decouple kernel builds
while preserving userspace compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209011104.2861=
034-1-rdunlap@infradead.org?part=3D4
