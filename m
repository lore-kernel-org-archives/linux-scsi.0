Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228589;
	b=SB0ygygPnoE50K6D2J3+6lPJstXoMPUf+0V5Oy9PXazVGVnvNaaw8jJWDbWrx8xQiIN4
	 4In0fnXVF6QyxrctY7kLl7DAnXzSwlJBjGI/X3rsk6QvyVDWdIENE69LEpRE1HlX8vY83
	 +2xEd3TfPNIIL2YCafcfix3zQB/J22X7pjDmPgIXV172XZbm2HQVExFYBujYIn91c/NDj
	 kPVL5aKqyOXZYC68cZ2U6GlDTeIjX8B1A6nkAfjRSDYrd/JBOcHmk3oihs+pufNheOtBR
	 pcubg7+cb9BYewVzH62vtZyGQ/jfpoBdHdQpzaPyoDnkYxWE/YAsxqInEVrGmy2qDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N9eJ6WqzVzHEETdqpwsRbCHzJ4Fv7TfSfhOj8yzfWxU=;
	b=qqg6VgJPoBsvGU94IHg3/0FeexkxJJFUOM8xsFB3Iq3sTyNABz15cJWp2B+Pa4uYVgyN
	 eB35OoSV6DBraYJzU3tDl3gYs7IYxQ7Y0lAJSJiJFqCmLPUCbNo4K8AeA/BQ5Lr3rFxFQ
	 /0GGrhcTtuRuv8IIy/NOYU0JleOMnH+caH7G7lATNe02D/mYjLea+h0O1Ty0JM+ex7qW0
	 Op1P/23b8TUZhVziQg49qvzmnNKBYCTVIOzU53Dvrzd1GKEZx/mmbGJoNszdnz0pnBFF9
	 D+wGOhX/BGhxJmL+fQ4+g69QYYYLvQeJQUHXlof4DQLTYvIbE8KF3myvrDpMVw9U5SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuIto02N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FA8606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 19:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuIto02N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC581F000D9;
	Fri, 25 Dec 2026 19:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228589;
	bh=N9eJ6WqzVzHEETdqpwsRbCHzJ4Fv7TfSfhOj8yzfWxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EuIto02NHMpoT1Go7CHX0jJlVjkn9JpkolMxXxDUMzWSQ/PM2WtL/zZf8DM2ziNj8
	 CLx47suUTgDhLF3gaQUDPnLfznoUMyJVkYeEkNRvpHGVfUVPxytGM0Z3Wa1hc7M1lI
	 LSdSKELT0cjysg2yeVPs5q9siwYrfBWARWU5rWKJ7xxbz/L7JVxVhtq9KgUxHAM6bf
	 Na7KBdE1t9xI0wzfGwB0f/i9q2KOQJuZBbbzku8pULJkyWR2FiaQj9WAI9DkjIjs1V
	 pdMn3MtEkJuf9X9X096SsXm1/fu0YxAPB6vFKwdakQgeVlryuxhVLXi55qHCn8Yyqt
	 mVcE0RJBjZGoQ==
Message-ID: <sashiko-outbox-288418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] sbitmap: Fix out-of-bounds access when racing with
 sbitmap_resize()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Sm9uZ0h5dWsgS2ltKE1hbEh5dWsp?= <malhyuk97@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225193303.970026-1-malhyuk97@gmail.com>
References: <20261225193303.970026-1-malhyuk97@gmail.com>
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
Date: Fri, 25 Dec 2026 19:56:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sbitmap: sbitmap_find_bit() skips valid words when
  __map_depth() returns 0
- [Low] sbitmap: __map_depth_with_shallow() turns 0 from __map_depth()
  into 1
- [Low] sbitmap: shift UB in __sbitmap_queue_get_batch() when
  __map_depth() returns 0
- [Low] sbitmap: underflow and stack OOB read in
  __sbitmap_for_each_set()
--

commit d47b401eb344bb0fa101373f2ca00f1bd0b99155
Author: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

sbitmap: Fix out-of-bounds access when racing with sbitmap_resize()

This commit changes __map_depth() to compute a word's depth from
READ_ONCE(sb->depth) alone, clamping the result to 1U << sb->shift and
returning 0 for words past the end of the bitmap.

> diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
> index c06c4bd923df5..b3a7425185762 100644
> --- a/include/linux/sbitmap.h
> +++ b/include/linux/sbitmap.h
> @@ -173,9 +173,16 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned i=
nt depth, int shift,
>  /* sbitmap internal helper */
>  static inline unsigned int __map_depth(const struct sbitmap *sb, int ind=
ex)
>  {
> -	if (index =3D=3D sb->map_nr - 1)
> -		return sb->depth - (index << sb->shift);
> -	return 1U << sb->shift;
> +	unsigned int start =3D index << sb->shift;
> +	unsigned int depth =3D READ_ONCE(sb->depth);
> +
> +	/*
> +	 * sbitmap_resize() can run at the same time, so @index may already be
> +	 * past the end of the bitmap.
> +	 */
> +	if (depth <=3D start)
> +		return 0;
> +	return min(depth - start, 1U << sb->shift);
>  }
> =20
>  /**

[Severity: Medium]
Can returning 0 from __map_depth() cause sbitmap_find_bit() to skip valid
words and return -1 on an empty bitmap?

When sbitmap_resize() shrinks sb->map_nr below the caller's initial index,
iteration i =3D 0 in sbitmap_find_bit() gets depth =3D=3D 0, skips scanning=
, wraps
index to 0, and still consumes a loop iteration.  If sb->map_nr shrunk to 1,
the loop exits without ever scanning word 0.

On a shared blk-mq tagset, queue_requests_store() freezes only one queue
while another queue on the same tagset can race in blk_mq_get_tag() with a
high-word alloc_hint (restored by sbitmap_update_cpu_hint() or after CPU
migration):

CPU0 (q1 resize)                  CPU1 (q2 blk_mq_get_tag)
                                  sbitmap_prepare_to_wait()
                                  sbitmap_get()
                                    index =3D SB_NR_TO_INDEX(sb, hint) (>=
=3D 1)
blk_mq_update_nr_requests()
  sbitmap_queue_resize(..., 4)
    sb->depth =3D 4, sb->map_nr =3D 1
                                    sbitmap_find_bit()
                                      i =3D 0: __map_depth() -> 0
                                      index wraps to 0, i++ =3D=3D map_nr
                                      returns -1 without scanning word 0
                                  io_schedule()  <-- hangs forever

With no in-flight requests left to wake the waiter, the task sleeps
indefinitely in io_schedule() (and BLK_MQ_REQ_NOWAIT fails spuriously).
Clamping index against the current sb->map_nr and not counting skipped
zero-depth words in sbitmap_find_bit() would prevent this regression.

[Severity: Low]
Does __map_depth_with_shallow() turn a 0 return from __map_depth() into 1?

lib/sbitmap.c:__map_depth_with_shallow() {
	...
	word_depth =3D __map_depth(sb, index);
	if (shallow_depth >=3D sb->depth)
		return word_depth;

	shallow_word_depth =3D word_depth * shallow_depth;
	reminder =3D do_div(shallow_word_depth, sb->depth);

	if (reminder >=3D (index + 1) * word_depth)
		shallow_word_depth++;

	return (unsigned int)shallow_word_depth;
}

When word_depth is 0 and shallow_depth < sb->depth, both sides of
reminder >=3D (index + 1) * word_depth are 0, so shallow_word_depth is
incremented to 1.  sbitmap_find_bit() then bypasses its if (depth) check and
can allocate bit (index << sb->shift) past sb->depth.

Current in-tree callers of sbitmap_queue_get_shallow() serialize against
resizes, but returning 0 early when !word_depth would keep the new
__map_depth() contract intact.

[Severity: Low]
Can __sbitmap_queue_get_batch() hit a shift-out-of-bounds undefined behavior
when __map_depth() returns 0?

lib/sbitmap.c:__sbitmap_queue_get_batch() {
	...
		unsigned int map_depth =3D __map_depth(sb, index);
		unsigned long val;

		sbitmap_deferred_clear(map, 0, 0, 0);
		val =3D READ_ONCE(map->word);
		if (val =3D=3D (1UL << (map_depth - 1)) - 1)
			goto next;
	...
}

When map_depth is 0, map_depth - 1 underflows to UINT_MAX, making
1UL << (map_depth - 1) an out-of-bounds shift.  Current in-tree callers
freeze the queue before resizing non-shared tagsets, but checking
if (!map_depth) goto next; before sbitmap_deferred_clear() avoids both the
invalid shift and an unnecessary lock acquisition.

[Severity: Low]
Can __sbitmap_for_each_set() underflow and read past the stack word when
__map_depth() returns 0?

include/linux/sbitmap.h:__sbitmap_for_each_set() {
	...
		unsigned int depth =3D min_t(unsigned int,
					   __map_depth(sb, index) - nr,
					   sb->depth - scanned);
	...
		depth +=3D nr;
		while (1) {
			nr =3D find_next_bit(&word, depth, nr);
	...
}

If start has a non-zero bit offset nr and __map_depth(sb, index) returns 0
(or less than nr), __map_depth(sb, index) - nr wraps around and min_t()
picks sb->depth - scanned.  Adding nr back can push depth past
BITS_PER_LONG, causing find_next_bit() to read out of bounds past the
stack-local word.

The only in-tree caller passing a non-zero start currently serializes
against resizes, but checking map_depth <=3D nr before subtracting would
prevent the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225193303.9700=
26-1-malhyuk97@gmail.com?part=3D1
