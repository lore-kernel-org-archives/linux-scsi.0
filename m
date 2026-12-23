Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013297;
	b=WGYihLErHaZEkUx1T/dRLrrzjvNhpWdpLLVXgCIAZB7HdRamDYwicWLP3R5noMcaZOmP
	 ZNe/r9+/ID7MVq4DoBNPyL5+LczrnRb1zGBJx6h15iOlEcmATeI9SdFJpKnaCUn4zTuXX
	 hXnoG/iJIUhVzEc+tYfZfsGh61MISMW0FdmGuzHxC8uXvSHkVpkpqxoUpA8lr6MFHZ7r7
	 FWPGC4Jr2xE7v3JR2ukJH9fcd/6j2KFjS9t9lp1HjfSuQrsDg6y1+m9cw23c3zNa3CM1r
	 M+At1KjEjTaQ8N/Zq2v0+ii95OKxxNRP71BOSjSuvAbdhf36ctpx1MlOUnxyHtyyLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4PJSNK59X00ZtxEsZycTZEh2s+aC2MGYGzHuIq2+MAk=;
	b=x/IFiOLaymtGch2/MRDbCH8L2VZ2PzR1VhRTNk9POo9HDNbDXEv/oy5sYAjvOimsoYcl
	 m60p5x+NzdAZj38FHlukUzr37YtocnPVNwquEYE7VOPIsGfpnwKsWpXGo4SMRKHmdpFb4
	 y3n7DVqDPOvhpOckab6TjnsmZZU0O2O8yBm6aC82VqFcPXuzbYc9T0exuucixQgy9Eg3c
	 E2wni40qaxjahMDIBK9Ex/Gz9cRru+shfZk6/+FIXcflPYs/q9wruYBp+Pi4oq4ovzVqp
	 uckDq3UY1GR6Y2PhrnjC0jBNhoUag35Av/SfLva1iPw76nefSd9limf5ScCowu3ONUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMZiAf3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67592606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMZiAf3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47A81F000D9;
	Wed, 23 Dec 2026 08:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013297;
	bh=4PJSNK59X00ZtxEsZycTZEh2s+aC2MGYGzHuIq2+MAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XMZiAf3TauubfZZbh7O8a5ovA3fq7pSK95elziS/K9w598VkrvQEEdCP+7Wkt3JVB
	 n1/a97swr3xvxr4zIyyDUtu/tjovJeusCG1yPtlJvduq8ebFtl2T/ybKW1Fn4UC7c3
	 VU14xbvrQ/Tos4OrGmcMGsl5zVguObvnZMIHlarNHLpDHQuiQ92h9y1dm3znVU8Nag
	 UQc//lB07xTEtTpkkYpjCbtd+5VUM+Rw4ko+Au/KZV75XJC7SNmlk4IDBNWenMjDU0
	 M5VUWSfsBb8UuW4e+rEKu2sagS00LN3AYlu1nuk8d0K2GzKXaLzKMBUB48Ax8hAgTE
	 uJh7oe9JMaezA==
Message-ID: <sashiko-outbox-285767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: be2iscsi: Fix memory leak on
 beiscsi_enable_port() IRQ failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179801266651.3142210.6155767892438769334@gmail.com>
References: <179801266651.3142210.6155767892438769334@gmail.com>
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
Date: Wed, 23 Dec 2026 08:08:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: be2iscsi: Fixes trailer cites wrong commit d1d5ca887c0e
--

commit 875c9e2794a6a07eed76d5958cee487d3da3522e
Author: Alex Guo <alexguo1023@gmail.com>

> scsi: be2iscsi: Fix memory leak on beiscsi_enable_port() IRQ failure
>
> beiscsi_enable_port() calls beiscsi_init_port(), which allocates the
> io/eh SGL handle arrays, ep_array, conn_table and the CID tables. These
> are only released by beiscsi_cleanup_port(). If beiscsi_init_irqs() then
> fails, the cleanup_port error path calls only hwi_cleanup_port() and
> leaves them allocated.
>
> BEISCSI_HBA_ONLINE is not set on this path, so a later
> beiscsi_disable_port() returns early without calling
> beiscsi_cleanup_port() either, and a retry of beiscsi_enable_port()
> overwrites the pointers. The allocations are leaked.
>
> Call beiscsi_cleanup_port() after hwi_cleanup_port() on the error path,
> the same way beiscsi_disable_port() tears the port down.
>
> Fixes: d1d5ca887c0e ("scsi: be2iscsi: Add TPE recovery feature")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  In d1d5ca887c0e ("scsi:
be2iscsi: Add TPE recovery feature"), beiscsi_enable_port() called
hwi_init_controller() rather than beiscsi_init_port(), and
beiscsi_remove() still called beiscsi_cleanup_port() unconditionally.

Commit dd940972f367 ("scsi: be2iscsi: Reinit SGL handle, CID tables after
TPE") switched beiscsi_enable_port() to beiscsi_init_port() and moved
beiscsi_cleanup_port() into beiscsi_disable_port(), without updating the
cleanup_port error path.  Should the tag be:

  Fixes: dd940972f367 ("scsi: be2iscsi: Reinit SGL handle, CID tables after=
 TPE")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801266651.314221=
0.6155767892438769334@gmail.com?part=3D1
