Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048884;
	b=VGuUvB7xS2nOi57vzlRos6IohACeH0+ifXjMmRSEp2EaUHSgwhHh0YhERfPNbMKLlT2K
	 OQwHhIFLBfu8LwVm/sAdvMLY3XvEkIKkt7NNaMtizFL899N4gEUS9OAN6yCUMGmVq8WIs
	 2baBgYyMAkcP2GpC1Zm04Ecf8LDY5bE81EWRn8zKUzhs56UB6E1f9FeXd9jdPFfWwxF5Y
	 c5m5umzO/W6x6uvs+I4TJRauwUWUai0hqrVpBWP0ofquEL67+gnJtVxLMHvOEKMiM2aca
	 jvpwQmxCU4iCVGYG/blbyTkjMnUNAT8r55P7K3BTA4PcU9H++wg08bwaNKYCXAEGq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K28nYQux+EkgD47SygyxwXwlYLCdsELQnWWxieTFlyk=;
	b=TeC4mANrn3uevVgIqgh+ulaM8RIjz8pimffhBbVjpalPxgbsi2uh2HvDXG472o36FVbb
	 CDmeFYMStzYXQpt7c8kt9s/ZdIlgb4viWO3FzpTfs/Ps1IY97TQffEkvhQUg0PCAZs0zO
	 RV86chWZCeULMitzyIcS+doavqyzGSQOG70zVOoHRdKq/R1qPbK3kyhS2DcEdPn4PvwJ9
	 +Rj92VXx3YlKkcST6yCMMWCJ2M1YmHCROeJAygM839z8w57aecOOD3D/NILNWDKBQK8Sr
	 Sbpchp9WJ+TZ5gfqrztbs/YeWLvtAiMZdoXSg+Jmb3zq8Dsic3B7cUUjvF3AMB4QaDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ibx/NcJL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47300606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 04:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ibx/NcJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA03B1F00936;
	Sat, 12 Dec 2026 04:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797048883;
	bh=K28nYQux+EkgD47SygyxwXwlYLCdsELQnWWxieTFlyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ibx/NcJLaRUoVWHFnrP7Jxe1EqQrMTaqT+xw05avJOACYsrzKvDRstckogfhgeDUv
	 NNLFEJ5FaiF/TXVx2emh05I6KMijMS6xgC1BfvQoe/JkU+MZjvFnlmcjM90YJEIp+e
	 lY1rUmQpddIc6Yj1oRf1pWFfQE70f9iZKd1NmvAAkC6/PezbTk6pkxYEiOrPT/FE0K
	 uFZFU3bWc1pTu1S7B3FwCCsDWVEH/q2QoD05Mbk/U5EvNWbs2/ak89VVJTtRRXwE1a
	 R7sCpC8zi55lS+BYe55R1ISBemUNpRmGRpLuIN46GkBT+ImnXojOvoTcE5TQVxKOIG
	 acinFUbYnjARA==
Message-ID: <sashiko-outbox-264994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: mvsas: lock mvi->lock and task_state_lock in
 SATA/STP abort path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261212040246.44460-1-zihengw03@163.com>
References: <20261212040246.44460-1-zihengw03@163.com>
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
Date: Sat, 12 Dec 2026 04:14:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: mvsas: Fixes trailer cites wrong commit b5762948263d
--

commit 65d12689bda1ed6ae57ba0f5ee5908bce2a9ea36
Author: Ziheng Wei <zihengw03@163.com>

> scsi: mvsas: lock mvi->lock and task_state_lock in SATA/STP abort path
>
> In mvs_abort_task(), the SATA/STP branch updates task->task_state_flags a=
nd
> calls mvs_slot_task_free() without holding mvi->lock or task_state_lock.
> A concurrent mvs_slot_complete() interrupt can race on task_state_flags a=
nd
> double-free the DMA slot and tag.
>
> Acquire mvi->lock and task->task_state_lock (matching mvs_slot_complete()
> lock order) and recheck task->lldd_task before aborting and freeing the
> slot.
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> Fixes: b5762948263d ("[SCSI] mvsas: Add Marvell 6440 SAS/SATA driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?  Commit b5762948263d
("[SCSI] mvsas: Add Marvell 6440 SAS/SATA driver") did not implement
mvs_abort_task().

The unlocked mvs_slot_task_free() call in the SATA/STP abort path was
added in 9dc9fd9484c5 ("[SCSI] mvsas: fix hot plug handling and IO
issues"), and the unlocked task_state_flags update in 95ab00038897
("[SCSI] mvsas: Fix oops when ata commond timeout.").  Should the Fixes:
tag cite one or both of those commits instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212040246.4446=
0-1-zihengw03@163.com?part=3D1
