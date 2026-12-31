Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753935;
	b=OaiiZH2qDuPV/M47fDQ+hn0otTwYKdgQCi+NmZzmVwxWSkIlq8fWx2yZsMSTw3jPT+qN
	 nyEz+SNQ+p8QEVlbvOTDMDPzBuqDfKWydqQqYpL+o3nTM/d0E3B2LDg+eUI8Tv4otD/hY
	 34RyJqkSe+4dtYbLcweJGA+CKgjEVmhdQZfXWt7BvKLDj/KPpk+Z1ho41AV9bQy9MoIlF
	 CqNsDG1JEC9Mh2UMC84TL7hdv6ZMSQnf3JEp1+xuNrpW/kGIdMu7hdAPPLL29tcs2vbwA
	 ipiMp2h5FJzVYTeCYlVpIboQPDjSApl9O/+NLOL0TnPzSKQlYE+i1M0UvwRcXDLJtrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EZHQ1hD4D5AnfJxkS3nJ8HJZLZuc9Ns662bMZfb3XEY=;
	b=KTvO/80/qHgQB1sdVAqV8fWXfq/vykx71ZX5FwVf5AkhD2xI86o91Iv/iQbd2OC8BXmy
	 kNeQVdSplMT1YGITfriy14Vp/NR8kY8lvxqrApfQZ2p+8v0q8/tX6Gmv3XxTuoZbtN1mP
	 LK+nGTsHrP5RxOSRogtSgrELFEljju8md1Yf8cRF4UmqUgD+5GvR/JqpKWqIgVzUManmi
	 n2yyyQUkI+dgTshfIlr32jngW9A4RK9ziTbIP5kUjAcd/TMJexdiKaX9C4IFpSjUjx7Vc
	 Wi4DESn5pKSDjXcmdnr1Qz3CqoybOTqoNdHci+tAfHJ8vlvtti1nZfLaCCbLb6OxzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZ2ZcZIr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DDE606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 21:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZ2ZcZIr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D561F000CA;
	Thu, 31 Dec 2026 21:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798753935;
	bh=EZHQ1hD4D5AnfJxkS3nJ8HJZLZuc9Ns662bMZfb3XEY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fZ2ZcZIrVNVTgrZ1rwM10dGyJaKnf+4UPoxj9wstXvoEsAR/ElLyfDW19QQNaRHxH
	 57pP5zsZxUenCQ7THkuHBRHrksyaxbgVXtyzkvDVMXmTg1iOfiPU2vUu3HdbXaWZrT
	 g9bQ9zS2FzXWl1qVXghHZq+djR+z11i21WWKLVRbjs6h6VLFl0B1+Q9dxy0ZFcEBQA
	 7zqKzturviAwhG5LWY8EeN1heL3sYCPGTKTK47H1uM4pHf9m5cE9btHqvM2ZAXJR4A
	 m2owC9Q9i92qRKhYUoCBmYBPIap1RtAxHvm38k+t9yODsvQnE2qRg30e1/yeQzuYPe
	 dj6noI0ievhkg==
Message-ID: <sashiko-outbox-294284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: g_NCR5380: Use appropriate iounmap() or
 ioport_unmap() calls when releasing resources.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matthew Whitehead" <tedheadster@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261231214326.12237-1-tedheadster@gmail.com>
References: <20261231214326.12237-1-tedheadster@gmail.com>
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
Date: Thu, 31 Dec 2026 21:52:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: g_NCR5380: missing Fixes trailer for commit b61bacbc2bf5
--

commit 4cb25a0538956c62597d91f83365efd014aaef74
Author: Matthew Whitehead <tedheadster@gmail.com>

> scsi: g_NCR5380: Use appropriate iounmap() or ioport_unmap() calls when r=
eleasing resources.
>
> The g_NCR5380 module has two choices when allocating an iomem resource:
> ioremap() and ioport_map(). The iomem resource has to be deallocated
> using the matching functions: iounmap() and ioport_unmap(), respectively.
>
> Presently it always calls iounmap() when it should call ioport_unmap()
> in some instances.
>
> A 'modprobe -r g_NCR5380' tested on an NCR 53C400A results in the message
> "WARNING: arch/x86/mm/ioremap.c:460 at iounmap+0xb0/0x100, CPU#3: modprob=
e/1097"
>
> Amend the code to match the function pairs ioremap()/iounmap and
> ioport_map()/ioport_unmap().
>
> Signed-off-by: Matthew Whitehead <tedheadster@gmail.com>

[Severity: Low]
This fixes a bug introduced when g_NCR5380 and g_NCR5380_mmio were merged
and started using ioport_map() while still calling iounmap() on teardown.
Should this include:

  Fixes: b61bacbc2bf5 ("scsi: g_NCR5380: Merge g_NCR5380 and g_NCR5380_mmio=
 drivers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231214326.1223=
7-1-tedheadster@gmail.com?part=3D1
