Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080691;
	b=yODbjbbjGxFkUsv1FzYxb8vJxHEwVEyog25lhWl3jvk6tuAB3pX+h06dkkxmCG6Jkwbz
	 3foOArV12U9i577j1NG2GQlPFiLmnCZVD9QAL8dKhbOCtWkUemstv2N7DLS2jODhFCVTk
	 U/IkTC1s49fF85bLG3iX7wCT/JdE9WXHnXAEiwEarhU06v7uZThvofXD1mdOR+D2YlFcB
	 r1A52jRmNK0zu13HP9vOTrs45vQVjTNpBSyRs1+Olhtt3cRCB/DzxGMZ2EHyyTuHLglPU
	 n2EOkD8UUPHm9PeMLpGmA4lkOne23QXvYbqQD0tYZClLeTmXmPdLqJW+UocMQGExMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XC7yGCzlobED7MVn8BRW+c3mhUQ7ADykCnS28f7FGXw=;
	b=uT+Z8j+QC1oyjZZF8wgl47HJef0BvAFulE2g588YcPqnhsI0DkOq9HXzTuQ4ZIAfH1WQ
	 SEm1tOUG6p5cYiS14WnUiRDgYOTOlO+pVgNfsWPcHrysK/7VqWhWsr2pVjA9Bk4HSeHML
	 ucbPqXj2Jx7sQoRdVwDG4o/WVXcU4uZZ310DpGSccKrppLmAD9bqdM3hGcDLNG4RmkS/i
	 CdcenN0S3o4H19EpVQztcxyiv8DUEtzklKW5CGKuImicyGUiUGa44ZkxMBY2T6ydFKnqs
	 PjaU9t0vuYPPG9Lr/7CKxy24Xrk56HPx9Tua/L1iipXvHz75BAX//WcAy+szt3yT3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6dEDO2f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AED606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 13:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6dEDO2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647F11F01562;
	Sat, 12 Dec 2026 13:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080691;
	bh=XC7yGCzlobED7MVn8BRW+c3mhUQ7ADykCnS28f7FGXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H6dEDO2f73aQpxz74P+KhU0R0QCi6g1WxoxiaWbADyS1RgUUjdxHLi/Tn6rGhcnKs
	 n42fBZpHTvThKITEzSSHxfYeeMRe1dCR6q8e0adxUHCNizzD2nfDiymQHmH7r6MRJ7
	 r7k12UDdxENtrDBaEFWtIvwKQJE1hRCTgrOdOBot0qm0eSuMXwqdDqmOR556mRD0d1
	 BTKwldaiJYXGY7OdRjNzYWgIKpUvgb3iTlPOWwDiwj13FndVQxBjXqTruzmcvAD+Uh
	 i1nWMpkEZoZ3eS1ci5EtI0bmHFEZlRpsGE6hOiHa2ZviIV/GIoqZGquag1bulB3quz
	 Ujq7txglmTTLw==
Message-ID: <sashiko-outbox-265568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: mpi3mr: Free driver_pg2 in mpi3mr_free_mem()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179707983250.2599090.7641438081229323020@gmail.com>
References: <179707983250.2599090.7641438081229323020@gmail.com>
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
Date: Sat, 12 Dec 2026 13:04:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: mpi3mr: Fixes tag cites d8d08d1638ce instead of
  fc4444941140
--

commit 90b02cf655398673863e01a25d167c1691f03ce4
Author: Alex Guo <alexguo1023@gmail.com>

> scsi: mpi3mr: Free driver_pg2 in mpi3mr_free_mem()
>
> mpi3mr_refresh_trigger() reads driver page 2 into a kzalloc()ed buffer
> and stores it in mrioc->driver_pg2, freeing the previous buffer if there
> was one. Nothing frees the last buffer on teardown: mpi3mr_free_mem()
> releases the diag buffers, throttle_groups and logdata_buf, but not
> driver_pg2.
>
> The page is therefore leaked on every controller removal, and on a
> failed init that happens after the triggers were refreshed.
>
> Free driver_pg2 in mpi3mr_free_mem() and clear the pointer, next to the
> other per-controller buffers, as done in commit f305a7b6ca21 ("scsi:
> mpi3mr: Fix throttle_groups memory leak").
>
> Fixes: d8d08d1638ce ("scsi: mpi3mr: Trigger support")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

[Severity: Low]
Should the Fixes tag point to fc4444941140 ("scsi: mpi3mr: HDB allocation
and posting for hardware and firmware buffers") instead?

That commit introduced mrioc->driver_pg2, mpi3mr_refresh_trigger() (called
from mpi3mr_repost_diag_bufs() on reset), and the diag buffer teardown in
mpi3mr_free_mem() without freeing driver_pg2.  d8d08d1638ce ("scsi: mpi3mr:
Trigger support") only added trigger helpers and an extra call to
mpi3mr_refresh_trigger() during init.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179707983250.259909=
0.7641438081229323020@gmail.com?part=3D1
