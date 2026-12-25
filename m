Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230692;
	b=UJYRQ9/tuyvfcw7ZWPSfBXfQvuEqAdDgrGlq3ULM7LI2xUgz93peFpQ2ZLAfbcXAQPWN
	 /DH2JY5HwjkZDSk6yT/TG3PFQuxRAEPK2rQ/GIjrzEMcbKAKTCs6KwpHH5TuXiZXSjJcR
	 q3Ci4WdIBvFiSoHXKqOUY5x/iU5WHOb4o7tOfytyAYNNNUkV5KgD6pXfInPRIbZKBY8oM
	 wK00ZloADxwDVaRaYpYsjzIK1zC9/gvKY7zNqfXKcBE8C6zOp9jkSMRcQXj1GN8WuC8Og
	 oXQwl9Yv8Lqx0uZN7Qeuas08OzCTo8OjM6DU5Qn+ViEGL4GFvDts5F4m/tKH5LCXbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q0R8ysFlDSy4GEL6BVcgrHG+cdbO/JPvP1Iep9jOwqI=;
	b=am7b78Fb64k0iWZgkDSbEc+W56Lb5qLvpcMGEl7lCAvJgtDSNlcz4VTbAVRf+l36KIi4
	 Zo/TlpSoeCsFnS29KHCwBuIBlivwsn1n/D3NekVdAysOpAj6ThjZBYqCbWz2L8QezS4Q+
	 i7OSX1mQ6UCJ5T6hNuwGfr995B8O6YHS1Wxebh3rmBAkcgjA1smSSW6pq3WQ+xl2W90QQ
	 l1vKonQg5RxjRbF0lwj5qEBM+EJsofIs5WndJjZARbbk2ZXIx0mNNFnJUiuZUfwVcb909
	 /giC5sjjC3+up9eCGbc+5sV58NPM6UiCVQ5ZlmjFkY6XV6y2ZsRBxlO8HfI5wf5VFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR7MGfCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB66606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 20:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR7MGfCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44F571F000D9;
	Fri, 25 Dec 2026 20:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798230692;
	bh=Q0R8ysFlDSy4GEL6BVcgrHG+cdbO/JPvP1Iep9jOwqI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NR7MGfCArWrMhzAeVGWUxB1O8HhtYFX0SwDW63r4eSvfPwHTcMTzUbRefkOB6FCBO
	 SKe8o08Ore/lok0n2BlutAhKQA5LP3V5AC1bEV95+l4PsNGc6L9BCgdA+mw7PXyi1O
	 NsxPc6+kOdLkinh72lCUwvkODOPQcqA1ksNFyGnQkJQfb5++sd18aCoA226QTyejD9
	 V4bhUAA0TAH1yijGX9u9BAEJa+GMp6F5IQDl5x1HaW+WWhOOAFdAvSZFhTnfJ5/PwZ
	 f9MIMyGdz2SChOC0zDdqvio1rnxcL383FqGJ+OJZcWYRdN9B/lJMrR7xT1XafoPv4G
	 GMKoRdbiT4CTg==
Message-ID: <sashiko-outbox-288438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] sbitmap: Fix out-of-bounds access when racing with
 sbitmap_resize()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Sm9uZ0h5dWsgS2ltKE1hbEh5dWsp?= <malhyuk97@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225201639.1058200-1-malhyuk97@gmail.com>
References: <20261225201639.1058200-1-malhyuk97@gmail.com>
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
Date: Fri, 25 Dec 2026 20:31:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sbitmap: sbitmap_find_bit() re-reads depth and leaves stale
  round_robin hint
--

commit 2f5d93e1d895bc3b2a537151e948c95dafecde0b
Author: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

sbitmap: Fix out-of-bounds access when racing with sbitmap_resize()

This commit introduces __sbitmap_word_depth() to compute per-word depth
from a single snapshot of sb->depth and updates __sbitmap_for_each_set(),
sbitmap_find_bit(), and __sbitmap_queue_get_batch() to use it instead of
reading sb->map_nr concurrently with sbitmap_resize().

> diff --git a/lib/sbitmap.c b/lib/sbitmap.c
> index 3ec95c95ae841..84404b46b5cb1 100644
> --- a/lib/sbitmap.c
> +++ b/lib/sbitmap.c

[ ... ]

> @@ -231,11 +232,21 @@ static int sbitmap_find_bit(struct sbitmap *sb,
>  			    unsigned int alloc_hint,
>  			    bool wrap)
>  {
> +	/* A concurrent sbitmap_resize() must not change the depth halfway. */
> +	unsigned int sb_depth =3D READ_ONCE(sb->depth);
> +	unsigned int map_nr =3D DIV_ROUND_UP(sb_depth, 1U << sb->shift);
>  	unsigned int i;
>  	int nr =3D -1;
> =20
> -	for (i =3D 0; i < sb->map_nr; i++) {
> -		unsigned int depth =3D __map_depth_with_shallow(sb, index,
> +	/* @index may come from a hint that is older than the resize */
> +	if (index >=3D map_nr) {
> +		index =3D 0;
> +		alloc_hint =3D 0;
> +	}

[Severity: Medium]
Can this second READ_ONCE(sb->depth) leave a round_robin allocation with
alloc_hint >=3D depth after a same-word shrink?

sbitmap_get() and sbitmap_get_shallow() already read sb->depth once to
compute hint via update_alloc_hint_before_get() before calling into
sbitmap_find_bit().  The index >=3D map_nr check catches a shrink that drops
word index, but not a shrink that reduces the depth of the same word:

CPU0 (sbitmap_get, round_robin)   CPU1 (sbitmap_resize)
depth =3D READ_ONCE(sb->depth) //64
hint =3D 50 (index=3D0, alloc_hint=3D50)
                                  sb->depth =3D 10
sbitmap_find_bit()
  sb_depth =3D READ_ONCE(sb->depth) //10
  index (0) < map_nr (1)
  sbitmap_find_bit_in_word(..., 10, 50, false)  <-- returns -1

With round_robin enabled, __sbitmap_get() passes wrap =3D false and the bit
offset in alloc_hint, so both __sbitmap_get_word() and
sbitmap_deferred_clear() skip bits below alloc_hint without wrapping and
return -1 even when all bits in the resized bitmap are free.

Because sbitmap_get() and sbitmap_get_shallow() also pass their earlier
depth to update_alloc_hint_after_get(), a concurrent grow from 0 between
the two reads can underflow depth - 1 to UINT_MAX, and the second read
contradicts the commit message's statement that sb->depth is read only
once per allocation.

Passing the depth already read in sbitmap_get() and sbitmap_get_shallow()
down to __sbitmap_get(), __sbitmap_get_shallow(), and sbitmap_find_bit()
(as __sbitmap_queue_get_batch() does) avoids the second read and keeps
both alloc_hint and update_alloc_hint_after_get() consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225201639.1058=
200-1-malhyuk97@gmail.com?part=3D1
