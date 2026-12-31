Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706991;
	b=dMNK57sZpGpvbBifYlBPdL0ZBPMIlc1zPU4A0lrPGmYpXIL/lxIvhhexMfGrs3Wmupas
	 Zg+OonwKcw1aAGoBjgsO3shum8NfzGa5vK9nMbLLYLPByJrWm+WHOd3qI4dmH1FkBI3Sm
	 iMNW21mBZbRixF5HC3op5ilkG4Xi7nwcBhNndPNOTgZpYfe6yBT/sUOkCXH3pfxt1wwsZ
	 6Rwfu9Hb0Of7SGswAqOMWbOs28lG0WKYKtHWrrJt9y4uVE/bPChxHkY8r7pVdZR/jNe+D
	 tC/GObm8mnKuL5pwmNT6leRSq8eM48VYDIICLWXjsEMsURIFMj0+3CGGg8YctqVQuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HsP3MSXfD+XgXORXBV3PTCXF/t124ub6LTBudL+xV4k=;
	b=vHqnYgHS3VoKl+4jfj3+VrocMEOMFFY5BP4xWmsND4YlGfwrhJeb4KNIVNrxrjYBC8Z5
	 6G0tDBG7uE5kQtWziXtgxupBotOkwYRLAtGyJY6HvB5SFzPqPviY+Aow4KTZFo3esYKtG
	 Gn/vJ3U5o6q62H4900DhRP7/YAvQKpOHKyExzauWaLDmuJjOfHXJQlo02Qd3NdcYn2cwo
	 4JX9XjUkD+GJal9KD5jv8xVpcfpdouO+HM5raOa25oHhodaqAcMSdoxepUo+9AozcMtyA
	 cDwTMNDEOS56X/vVHmdMMdyZMDt8AmvTOkmpGRtpUKt1DB3Otrf8UeudscUMq3kHzSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJ3FF+Hw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3EE606A683
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 08:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJ3FF+Hw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E991F000DA;
	Thu, 31 Dec 2026 08:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706990;
	bh=HsP3MSXfD+XgXORXBV3PTCXF/t124ub6LTBudL+xV4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bJ3FF+HwvnMYquAqSgBgbX3+vc3E6lgsMP6ntEgCcWVSZyWTY3hB0g0ZtKnY9fotT
	 5/wtnVGGPdbPs7CBBccF9XKddUvy5KZ9jvbWaE9WTy2VCG5DaTYCA1pccBrMftmVn9
	 wsPesKkNg6WATM4hDTMClBQ38Qz1nPp2dFSh6hGjg1D7QAoVJ1kntW6sRWAq5A9DeG
	 K0A1TYV41ce05K6H7XmBIaC9slzy0HWT9iml+Tb/ymrsCdxDXhDawk4NtVmUVChmbk
	 qHvSHygsrN0dXz/Lj2lCL2B1FhLhP+cDceI/KJy/ert015PLF/n1ZqSl4PAPNTE+br
	 u16ZwRejA1bug==
Message-ID: <sashiko-outbox-293752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] scsi: mvumi: Clear DRBL_EVENT_NOTIFY before
 allocation to avoid IRQ loop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261231084138.633091-2-congnt264@gmail.com>
References: <20261231084138.633091-1-congnt264@gmail.com>
 <20261231084138.633091-2-congnt264@gmail.com>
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
Date: Thu, 31 Dec 2026 08:49:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: mvumi: Fixes trailer cites wrong introducing commit
  f0c568a478f0
--

commit 8199100a94e628a8318d3aa1d40f641b2b446215
Author: Cong Nguyen <congnt264@gmail.com>

> scsi: mvumi: Clear DRBL_EVENT_NOTIFY before allocation to avoid IRQ loop
>
> In mvumi_launch_events(), the loop condition checks
> (isr_status & (DRBL_BUS_CHANGE | DRBL_EVENT_NOTIFY)), but
> DRBL_EVENT_NOTIFY is only cleared inside the if (mu_ev) branch. If
> kzalloc_obj(*mu_ev, GFP_ATOMIC) returns NULL under memory pressure,
> DRBL_EVENT_NOTIFY remains set and the while loop spins indefinitely in
> hard-IRQ context.
>
> Clear DRBL_EVENT_NOTIFY unconditionally before allocating mu_ev.
>
> Fixes: f0c568a478f0 ("[SCSI] mvumi: Add Marvell UMI driver")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

[Severity: Low]
Should the Fixes tag point to bd756ddea18e ("[SCSI] mvumi: Add support
for Marvell SAS/SATA RAID-on-Chip(ROC) 88RC9580") instead?

In f0c568a478f0 ("[SCSI] mvumi: Add Marvell UMI driver"),
mvumi_launch_events() called kzalloc() once and returned on failure.
The while loop and conditional clearing of DRBL_EVENT_NOTIFY inside
if (mu_ev) were added later:

  Fixes: bd756ddea18e ("[SCSI] mvumi: Add support for Marvell SAS/SATA RAID=
-on-Chip(ROC) 88RC9580")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231084138.6330=
91-1-congnt264@gmail.com?part=3D1
