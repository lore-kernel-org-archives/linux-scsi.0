Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721503;
	b=KUwjksqKbTXQMzA2aAcTAkCLmaLEu2KKXSzNBHHg1JgnNJjvCAmo4zPjY5VKzVhZsMHg
	 h71a+tb9+0780hlEGOsDBrGU+Kmyy8T1WG1zE3rsDRKDCguR3RqBBoC3TcicTDmMBgvJt
	 QaehOSnJTvO/KpvwictevcE9TlJHZF9OqPHt5hf0M428+wdLBlBjQ2caYzwODNpzCqze+
	 Lm78zmEkwizTPYhB2HPX60Fpbmwt0ScUG8M0cJJgbk0EfMINjSJHlQ9owTb/QQTjRaWet
	 r5zdBB7e6/E7ZLR27ybfuNMCEPXxLaur9Jr1jRobRS6EqE/VRBPIRsdjHaEFow6d3hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jv+0B0U5HmbIKFHbHzpv1dorSjwasYcADcmmQo/x26s=;
	b=LAymIfAE53IqTH+UqMfN1diZ6wbYRnAijyX3CCpH2h/saPsjKf8XTpjK8zItLOTVg9i0
	 tSgJ1wPBPcmawcIPlvWCPH/br1hT5z1VOBGuq41Qmgyj6P1Xt28jX9t3Kul9oqJcuDuyk
	 5xiaBnEKFvFrBn3y1QwU71ze5ao2s3jEqKH8Ij2NQuIIOAtsIiBOXcwii4dT5vRvsvgJ8
	 CrfJQLNNhJw52j7YKYjZGgydXJcjbf10BRJ/QrH6PLP2f7Tk4nVt6U53wTNxMssNjaWFe
	 ikWyzWQBX9OjzAUpHzorWiMelNKiymHBBjNCd40SbFI9b95rpey2YfDaIuj7rfd0r4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1eUMtsI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625B4606A32F
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 23:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1eUMtsI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E21F1F000D9;
	Sat, 19 Dec 2026 23:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721503;
	bh=jv+0B0U5HmbIKFHbHzpv1dorSjwasYcADcmmQo/x26s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U1eUMtsIWXSSNMRV4M8gMVa3KwS4gXzEZDPsRfYk1XLL+D5KHlb/A9GBWX7vo/INr
	 0IKNM3pGN2ZRgYCnw53QwGvBBcj1M7FtijgLgCA9friCGeoEiwJdIlnEdFQCYCFK1Q
	 BPOu0sHTD4TVMuLVV1wY9S5PJge9Vd9TSYhr+rwFVRfBHPQE0lvU1T1EWm7fE4l5pi
	 +5S2wIZetXP7Mzf6ZsJta5xFIqGRsXiZ3UK5sdK6LGuO8EpMNd1lkig9RvEBG995NT
	 126qeAE333q6eVHH1Pn6VulWeViAdiZS1yF73POHAefmvba1mdEG8OtRiofTm9up3e
	 UalcU8OZKkJiQ==
Message-ID: <sashiko-outbox-279918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: be2iscsi: fix NULL dereference and DMA leak in
 beiscsi_alloc_mem()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261219225647.31479-1-davemadmaxxx@gmail.com>
References: <20261219225647.31479-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 23:05:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: be2iscsi: missing Fixes trailer for beiscsi_alloc_mem()
  bug fix
--

commit de3664aaeec674f391249bd4445e378611001233
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> scsi: be2iscsi: fix NULL dereference and DMA leak in beiscsi_alloc_mem()
>
> In beiscsi_alloc_mem(), if dma_alloc_coherent() fails after at least one
> chunk has been allocated (j >=3D 1) or if kmalloc_objs() for
> mem_descr->mem_array fails, execution jumps to free_mem while
> mem_descr->mem_array is still NULL (the newly allocated chunks are only
> recorded in mem_arr_orig). The error handler then dereferences
> mem_descr->mem_array[j - 1], causing a NULL pointer dereference.
>
> In addition, the unwind loop 'while ((i) || (j))' exits once i is
> decremented from 1 to 0 with j =3D=3D 0, leaking the DMA buffers and
> mem_array of phba->init_mem[0].
>
> Fix the error path by first freeing any chunks recorded in mem_arr_orig
> for the current entry, and then walking backwards through phba->init_mem
> from i - 1 down to 0 to free all previously allocated DMA buffers and
> mem_array allocations (skipping entries whose mem_array is NULL). Also
> cast the stored bus address to dma_addr_t rather than unsigned long.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes a NULL pointer dereference and DMA leak in beiscsi_alloc_mem()
that have been present since the driver was added.  Should this include:

  Fixes: 6733b39a1301 ("[SCSI] be2iscsi: add 10Gbps iSCSI - BladeEngine 2 d=
river")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219225647.3147=
9-1-davemadmaxxx@gmail.com?part=3D1
