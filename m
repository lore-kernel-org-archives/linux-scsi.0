Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286271;
	b=PsbqeyUjDGtaqvHzwVkeUFV6BWCf5wE0EHsUWCL3e/FK5+F9/WnVUzjN7qESKIXDZBE3
	 g7eLmJg+8/+V8dCd8QVAQ8Do0fBmhyWDNcmuhGnPq9/YgDjZyBm01CEoVI4FuYvcAZ49O
	 rYcxcDzpqs0GamSs8SfNO1XisAJh08dzdmBq4ikET4LyQWhuTT5PVgexMJ++lIQB75dzH
	 qccWNMtNQBbHlqYFMtzrBXk3RvZkvVRxtkgGSTvn4vivbdpU+r0SaPPAvaoZCk60VhsSj
	 DQarWelktpYYlNk+QgVGv0UrwGY29Sdnmq9d/sUb/aCUw/dteubQBfQbo4hIbNsW4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rmqGIdfeYIqsHDD8w60tbNz8Av81sv1DhnnHU1ctpW4=;
	b=m6+H2C+U+Z0ubPDpsa7cThejmC/unANJZWU0Al5Mr87KLoYt+i48pMAAfuav4623KaXP
	 QGsNfBXmGf/ecKxVNqZXAMYKRINs+20H6ZycdE3rLbi+R8hhAdMHJezOcGp3s0KM7ryiu
	 1sYyQ/lBuJNKcalDvw7IChjsaN3baAZeuehSgPCBWh9IdzJ5tG9TvyipZtkmN36rY18J2
	 nfNr3QQZUNTmPb5zzKenhbN7Sz8B9VSPLkM0v2wQkEuNHIfQza9+AP97PdohMjbpM6lc5
	 28sC1lXgP24WR2i2ReRjIqC2PncbaArLi9j5JGBdRbCbnVui2Kb9F1/YsW0OIAJaHDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4KW7sd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B94606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 11:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4KW7sd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC181F000D9;
	Sat, 26 Dec 2026 11:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286271;
	bh=rmqGIdfeYIqsHDD8w60tbNz8Av81sv1DhnnHU1ctpW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D4KW7sd4iCtY1de4cw29nK5p1d1FoW9A7ADEwLHg2z/y986ytPoG/7qnAjYN6EV3n
	 fFUJAcLIQsUGrId606N3fMr4lTCnjbkZSBGZA57/ph8oLMSFtMf4u0sZBULjpU5odg
	 KBqcydgGyyugvINxnNVjYo6m08jhjORdd4NUID09bFus1nTtV1f0ldB5PkVdCGfcXt
	 SZRHRElnqs3PAV45hl1d+JX0gm233xqCTjPgWMXSMNmq4frr6PBY3kVEaSpmWvH5Jl
	 mLz7ba8z+kccyoLNiTLjH0W3uIddcHSE+okiKPXNmX50otmd7YTiMN0hua5yv4RGah
	 NjGTaE1va6qZw==
Message-ID: <sashiko-outbox-288879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ufs: exynos: Access HCI registers only while
 core_clk is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261226-scsi-ufs-exynos-clk-order-v1-1-9bb8213f1551@gmail.com>
References: <20261226-scsi-ufs-exynos-clk-order-v1-1-9bb8213f1551@gmail.com>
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
Date: Sat, 26 Dec 2026 11:57:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ufs: exynos: Fixes trailer cites wrong commit instead of
  91c49e7e82d7
--

commit b217d2e44fdf5e5ef42b975475ef1da4e8c29845
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> scsi: ufs: exynos: Access HCI registers only while core_clk is enabled
>
> ufshcd_setup_clocks() invokes ufshcd_vops_setup_clocks(..., PRE_CHANGE)
> before enabling clocks on power-up and POST_CHANGE after disabling
> clocks on power-down. exynos_ufs_setup_clocks() currently touches
> vs_hci MMIO registers (HCI_CLKSTOP_CTRL 0xb0 and HCI_MISC 0xb4) during
> on/PRE_CHANGE and !on/POST_CHANGE, i.e., while core_clk is gated off.
>
> On platforms such as gs101 where the UFS clocks are marked
> CLK_IS_CRITICAL, the unclocked accesses are masked. On Exynos7,
> ACLK_UFS20_LINK and SCLK_UFSUNIPRO20_USER are real hardware gates, so
> unclocked HCI MMIO can hang or fault. Peer drivers (ufs-mediatek and
> ufs-qcom) and Samsung's universal7420 vendor driver all run HCI
> register updates while the core clock is enabled.
>
> Switch exynos_ufs_setup_clocks() to on/POST_CHANGE and !on/PRE_CHANGE,
> update the direct call in exynos_ufs_pre_link() to POST_CHANGE, and
> guard the callback with exynos_ufs_core_clk_enabled() so remove/error
> cleanup after a failed resume from runtime suspend does not touch
> unclocked HCI registers.
>
> Fixes: 55f4b1f73631 ("scsi: ufs: ufs-exynos: Add UFS host support for Exy=
nos SoCs")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
Does the Fixes tag point to the wrong commit?  Commit 55f4b1f73631 ("scsi:
ufs: ufs-exynos: Add UFS host support for Exynos SoCs") did not define
exynos_ufs_setup_clocks().  That callback and its PRE_CHANGE/POST_CHANGE
logic were introduced in 91c49e7e82d7 ("scsi: ufs: ufs-exynos: Add
setup_clocks callback"), so this should be:

  Fixes: 91c49e7e82d7 ("scsi: ufs: ufs-exynos: Add setup_clocks callback")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-scsi-ufs-e=
xynos-clk-order-v1-1-9bb8213f1551@gmail.com?part=3D1
