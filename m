Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597566;
	b=wGazoW5/rZDfPGEZmtC5plEEPwZuDHGqDSmtoaNLAVAH+8sekdh5f/jB3URDqzsEhk0K
	 w/I5NGxX5ZX1J/5WrHBlH6clv1hVYNH4wy1bpIt2nrIRJuk2v5pEACDHDqoRdG9DGciVM
	 AktC69SyWKumOL0ohSJtNZhsBfGAtOl+eJt5kNYtQXEKUtfYtpUQ9VnGjoXsMYbd2IOdW
	 Pp1TGZkY9JJGLCwbzG8mdmDcyulkWv3QFMj492iQcov1sbj610cHt/ZcdwM4M4K0lvU61
	 Fff5vIJNfbMxQll9bya/uyZToGeqPZ6DscbafnlJ3gul6wcsznzuBp+fXZUbZey0IAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=asTKUQ9f+Nlt9hM88HUUV+s8pmx8/b1i3CXymMivajM=;
	b=kHJa4pHWlzCs8T+yn9oWsTi0ncUTENevFcQ4PNP/ojilJ9/6oyEXwrrkBXjPZ6TIqDfC
	 sdcqE2DCObLFYdmGl0GB0XXtBpjaCWS7B+jfB/l/j9mvLfM0ZzPJneBGpXj0WzHyldGuL
	 ujDGXedZFK5xQqL799M9PRMwniex83hR9Degw4VrsMnIUXjoFPcj5qMuqG2AI0Kfjq1ve
	 PjA+NLRWYSFuVpeRYmm7iIGn/BMXnaGq8bXP3UvsT+tmi5e8tnPwtXy7+8CYFu11zcHuK
	 S1+X0uIMbZJhv5/t2UF7sZQ9WUeEDWH14Ttl4OmbBcMuAPUPaFuv4hEUfHdEytkx87A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTet5Mjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9936606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTet5Mjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2DB1F000D9;
	Wed, 30 Dec 2026 02:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597566;
	bh=asTKUQ9f+Nlt9hM88HUUV+s8pmx8/b1i3CXymMivajM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kTet5MjyzweFXSbLy0H9UiV/4q974ESwKmHClUkLnLZC56Xx+6J8BaNF1lr/+wMAn
	 oIKvzMa2UHlUMNMLWnivj30V5fH+iuxGGYESJMlMkbEj2KVrY6n5Mf1vF3JPiBtTYb
	 83wMvGihkCCbIsn4YuuRLqdCh++EH8Yno3HaPAgLFp5vZLYS4ZcSgkWA02yFoLwjuB
	 ZSwIGtsPnOBqjC0PGA53ZyPri9ecEwlehohnshDZBqIZN/NTIXTLw/7z/F88JvalOU
	 0HiOM9vsDFZ3nfk84+b9W+pbENXXNg2xkCSjRILdNNe2QIEnAjrmOwTPTbxRvbiiFE
	 c0Tt2nB2C9Y3A==
Message-ID: <sashiko-outbox-292255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] scsi: sd: fix cache_type_store() race with
 sd_read_cache_type()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261230021359.617093-2-dlemoal@kernel.org>
References: <20261230021359.617093-1-dlemoal@kernel.org>
 <20261230021359.617093-2-dlemoal@kernel.org>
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
Date: Wed, 30 Dec 2026 02:26:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: sd: inaccurate Fixes trailer in cache_type_store() race
  fix
--

commit 4631374623d9087eaf63227b76c23728b2cf416d
Author: Damien Le Moal <dlemoal@kernel.org>

> scsi: sd: fix cache_type_store() race with sd_read_cache_type()
>
> cache_type_store() and sd_read_cache_type() may both set a SCSI disk WCE
> and RCD flags without any mutual exclusion. Since sd_read_cache_type() is
> called with the disk queue limits locked (after a call to
> queue_limits_start_update()), move setting WCE, RCD and cache_override in
> cache_type_store() under the same queue limits lock, after calling
> queue_limits_start_update().
>
> Fixes: 1122c0c1cc71 ("block: move cache control settings out of queue->fl=
ags")
> Cc: stable@vger.kernel.org
> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>

[Severity: Low]
Should the Fixes tag point to 39c60a0948cc ("[SCSI] sd: fix array cache
flushing bug causing performance problems") instead?

Commit 1122c0c1cc71 ("block: move cache control settings out of
queue->flags") only converted sd_set_flush_flag() to the queue_limits API.
The unlocked writes to sdkp->cache_override, sdkp->WCE, and sdkp->RCD in
cache_type_store() racing with sd_read_cache_type() were already there.

If this queue_limits_start_update()-based fix is only meant for kernels
with the queue_limits conversion, a version qualifier on
Cc: stable@vger.kernel.org can limit backporting while keeping Fixes: on
the introducing commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230021359.6170=
93-1-dlemoal@kernel.org?part=3D1
