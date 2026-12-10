Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917171;
	b=d2gb8ffZ+FX9vNpHXnG9nWNzEUQu3CQ/zfczrqR2uHR0AlQB2fjddlF7fJFBk93FCjOs
	 5rH2rax2Jj5cxoNpeUf9NDAzZbbJJeCny1Vi6yK1Y7cuQnZoZXuc68YrvFZgGrgW1nLoR
	 4t2lZf2Xfb7OD9B4RjX+VzFoBSdqmAfwLrSuOOrVkFjgf/Stb0XK1C4NkOmNsNwYhSrFI
	 cvzoR3TTyUe6LUtMHfa7lSg3Kc+Ztcbn+5vQvV6QVFp0Y/rZpxXBRTlr4BdWRFH7zzC0l
	 4xueQHIC9hYBWMwcGhl1v/714KjX4bKHDxAhILSqy1bSE4s7jmLCJOg1kOey93s+xPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PCwrGXtDLQ6R7bzk9o+bS9HmqYUz0nfH/QY4foq81N8=;
	b=WPlBzpygQSK0fwtK+LynYxSNklT0QUIklwfaeXf6RuhnhFkoNrx8ZnNNDYylZlc0I/Ns
	 hUP4eBQXmNF1dNLQjkficLnj9VWrawUHDxCgNs0FEfuNMfZpG/WWVsz+2Q2ubyyR1zeLu
	 OyF96IeGAMJn5eymXz56c18UzLExkB3j+4Wqghb1NuS7pM4Zw3L+z9aCzLidUD5qAP+0q
	 1JVhtagTvmd9yERPJcSEPsNAQWVDxhyHH6xKNebih0golIZqU+9xZIeCikixyp7zNjN9R
	 FNCTt9WN3FR10sKEOSQT963eM3tszRwoEIZ2SI3dcMpONzp+N685/qtECg26rgLGj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzV6w78G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F3560A2621
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzV6w78G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB5101F00A25;
	Thu, 10 Dec 2026 15:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917170;
	bh=PCwrGXtDLQ6R7bzk9o+bS9HmqYUz0nfH/QY4foq81N8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KzV6w78GE4udBNsBNB6YHc8Qgv6yOlEcnLzROonOlMnShxe2BTawZD/z3ptj/iIMj
	 6ertLugc2m/QygQeJQc3k8eFXdlz6wis/f1Q9dmTLLRZq3FlVkFwy4Ogk7fXiZaF+y
	 o44ZqTXXsqBxOn0ORQdnOYIeYH3SlTwIZaZ/UxSsfnCs5RZ9G9GVb/0JBlV1Gv2L17
	 oYXfWAZhWViDdDC7t9MNoHMFow0Ew3T9njuOO8+Jc2c2POQfaRhSGIBFKAV/tkgQWN
	 ivsTixNVC+vmj92j+Rvrx3U4/T47sq7/NZ3t5jDMV9v6jLfp6QCaeSeeIF9ek8VvUt
	 MSYACVOJ3K6lg==
Message-ID: <sashiko-outbox-261483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/12] scsi: qla2xxx: Skip vports already being deleted
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-8-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-8-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:39:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: qla2xxx: Fixes trailer cites nonexistent commit SHA
  b42d4888f2f6
--

commit 0121b980b0698ec6401d91e6b7551a32ba4b7415
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Skip vports already being deleted
>
> qla2x00_quiesce_io() drops vport_slock and marks every vp_list
> entry lost without checking vp_idx or delete_progress.
> qla82xx_restart_isp() checks vp_idx only. deallocate_vp_id() does
> not clear vp_idx, and vport_delete() sets delete_progress before
> freeing vp_fcports. NPIV on 8031, 82xx, and 8044 can run either
> walk while a vport is deleted.
>
> Match abort_isp_cleanup(): take the vref only when vp_idx is set
> and delete_progress is clear. Keep the vref wake and tvp reload.
>
> Fixes: b42d4888f2f6 ("scsi: qla2xxx: Fix use-after-free races during vpor=
t deletion")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
The Fixes tag cites a commit SHA that does not exist in the repository,
which breaks automated stable backport tracking.  Should this reference
6efeebad338c ("scsi: qla2xxx: Fix use-after-free races during vport
deletion") instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D7
