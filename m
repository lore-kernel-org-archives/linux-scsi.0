Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531662;
	b=bGwV3BOHm7EnR9KiGy0ZXe+pa4z8QaRvM+UqhTJ/USfE5fgZV0fNxm0Rtlu2UBUQrpCS
	 5lNR1cmVpa7lkziRpYpbKiFEM9PkQsXKY3lllfzbK/5OoxJTNT6h/FqRpJ8FkVvlrQeQY
	 0kG4F+JynSZ6d5y1u1u9cHKiXvFzBSoX28jDBEYMMgSybxXPQInG9UC/IZs394oH2DVO7
	 mOIEnnJkCg0Yjb64OV8XFaZTx0ra/nT1G76AVX/Zs/g+oxPgLq6zDIyva1mei2qP494kS
	 yvcfqf9If6rxxOOsFqJMrY8qruIQNe0im9xNZcWHqD7JwBWxDv+bsmwKbscjxvA/wxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wwH95I5eVMwC0rc11GkUc2WYHtLGWPECoYkcZYb8XYo=;
	b=Gtg2W6UmxPpUswrNmBObNuUFTWz5FAgPqdjtaiDVN7x5uLnx6TcCckLDIn9u6eNFfry0
	 iin8LDyAZasOnHJ3HZy3IxDqkcfMzMNxz7XcZh3OU4VV+NIVCoE9z79Qkm5KUCphojZxW
	 lXo9o06AriAYLCDnXy/0QqIIla+CKPNoiWsrAWxIuiJfUXA6p8/y1YABPnHzk4s6lk7P3
	 n3XZukR3NegpuIIt06D/SrkjmGtGbYhgcgS3vhg/dNwQf0OYC5Qw4oQqTPFRhaZgVaTp2
	 p3+Wr4M2UB1tx8kni88g0qEar7CMdzZWYfjKhhtf6tO8v0f9Urf+d71yYQ/f/zqX9IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL4I4eVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872F6606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 18:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL4I4eVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523C21F000D9;
	Thu, 17 Dec 2026 18:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531662;
	bh=wwH95I5eVMwC0rc11GkUc2WYHtLGWPECoYkcZYb8XYo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZL4I4eVxnQM1ZhWz8JmbHrNV1jc1dPzjrqOp8VNMS79W9XCDU4nw0btqf52tDVrvM
	 ixwFtLVfyRz4fVGZToOLw38d7Iitva3vRYH3ISirvI1zWdWTXDu72Fg+kFU0sMKi/G
	 xMo4tGQF0AS4W7aMUMi6DiVTAikGQpxEay9kEr8xiyAzFSe8ol5qicxUG08z7OfbpC
	 3ba/xqR+g4LDzP2fU0BLnCGRYf5dGDeMilluE9mRr6J+dj2Qwb9z/r1F/kcJeJ96Tp
	 rC5DozkhrGiTspnC6PqHtE3Q/w1UCvckFSNydJtHNReQ6Ogg5PcQNJeeKuoI8aQEtI
	 eQk3ndOqYsa8A==
Message-ID: <sashiko-outbox-275893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/12] scsi: scsi_debug: Prevent integer overflow in
 LBA range checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261217180314.3449707-4-lee@kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
 <20261217180314.3449707-4-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 18:21:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: scsi_debug: unpaired READ_ONCE(sdebug_capacity) races and
  tears
--

commit e67281f75a368dd2440ae47b512a36764d559a81
Author: Lee Jones <lee@kernel.org>

scsi: scsi_debug: Prevent integer overflow in LBA range checks

This commit replaces the lba + count > sdebug_capacity checks in
check_device_access_bounds(), resp_sync_cache(), and resp_pre_fetch()
with overflow-safe comparisons against a READ_ONCE() snapshot of
sdebug_capacity.

> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
> index cd15fc6c120d1..305a04bba7a47 100644
> --- a/drivers/scsi/scsi_debug.c
> +++ b/drivers/scsi/scsi_debug.c
> @@ -4012,7 +4012,9 @@ static inline int check_device_access_bounds(struct=
 scsi_cmnd *scp,
>  					     unsigned long long lba,
>  					     unsigned int num, bool write)
>  {
> -	if (lba + num > sdebug_capacity) {
> +	sector_t capacity =3D READ_ONCE(sdebug_capacity);
> +
> +	if (lba > capacity || num > capacity - lba) {
>  		mk_sense_buffer(scp, ILLEGAL_REQUEST,
>  				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
>  		return check_condition_result;

[Severity: Low]
Can READ_ONCE(sdebug_capacity) here (and in resp_sync_cache() and
resp_pre_fetch()) race with writers or tear on 32-bit kernels?

All runtime writers of sdebug_capacity, such as virtual_gb_store() and
resp_readcap16(), still perform plain unlocked assignments without
WRITE_ONCE(), leaving a KCSAN data race.

In addition, sector_t is a 64-bit u64, so READ_ONCE() compiles to two
32-bit loads on 32-bit architectures.  A concurrent virtual_gb resize
across the 2 TiB boundary can yield a torn capacity snapshot, momentarily
accepting out-of-range LBAs or rejecting valid ones.

Using atomic64_t (or a lock/seqlock) across readers and writers would
provide race-free, tear-free 64-bit snapshots on all architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217180314.3449=
707-1-lee@kernel.org?part=3D3
