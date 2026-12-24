Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139870;
	b=PcouDe+dm7iJ6wf3hFCaRDv2b8BLts452+RT2Kn9fH/Q1eqyzFnbn3MjFhA5QPVitbLs
	 dzeFtIGM2gEZowDWdguZYS9sZyg3pT0hnvOeDNrO1xEUNmMXSDHYd3ubqLbzl4f0cRwOI
	 P4+DjDg6+Nfjj0tiAsm15YtK/6WDNInUzJ2sMZe/Hp+fLKKVCODlYjFtJqOw7/BVZfgkg
	 INeJihzGhmy+9Ksh1WUARgP0PMilBDLSL2ZrBINrYQbcQRSnzBb9bSnHEff66j2Y6YuNh
	 bFDD8bBquxCjr63kItZcS6llSZQRcnYtIPXntQs3h/XeQXdY4EKnLgKtcdDr/jT9Ewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R4L+IpfasBFXGoF7in9FAoJjqxo1VlwKKg6p+xGVFmU=;
	b=Bc/jMcq+FLuavO3LSKGmhpTkHoVB6s4ddjB7ynTh/u7hot9yeigdsQbenb4KhaohA9NX
	 mr0oGSa5l589lZNT0tx0T1j7ZOS2aWGE3cEk/5rV681S166aVTsL89vk9hHizIdvBIrq6
	 uSbqOXbwqBLXOeb3rosMe6eqGr+IOowP8/tctDSUDwbp6qcRUKHQs84M0c0Ur6H7AAliS
	 h3JDR5harzD9ZyiF9uHT62rhHi+sqV+p4Bo4v6LWx8jqnyhPS76el1LVtqxBc4tVmbVO1
	 TXWBnZIbS8tNn3HL5jN7+iiKu4tB3GSwHQINzUPl+R0JgxWi3gc6yBtQY2+ckYu4pCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnxfoiTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04101606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 19:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnxfoiTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9961F000D9;
	Thu, 24 Dec 2026 19:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139869;
	bh=R4L+IpfasBFXGoF7in9FAoJjqxo1VlwKKg6p+xGVFmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EnxfoiTUMdwbR9B1QW+CI4GZPe9z1pWIJQTh1ZdsRFG4005Y+bKa2iu0ovN/hIT+V
	 RGi65FzwLS4EvgRS1KdJfsvF4csC9BvqLtjA651WeqYXdIgmP+/A6oIZ8Jvm1+2Oy2
	 9NHj+GxndN756O72t09gQCnkfPAEBHprYpPG4gYJQSrxFrYRYatLdpeJvnHcv/kSpo
	 tELbFVp/ue0hOZ23d+8guhqvLdAMp+p8Y4h1zl2pMRZNdvTENvELv7XYUaBnOeShaF
	 OLOzoC4v0Dh0+090d1vF8TOjlDBUpIFCnygyLyHWtLVp8YH/pWwnpRZNwtrliqYwCd
	 WIRuGoJQvH7pA==
Message-ID: <sashiko-outbox-287645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: leapraid: return -ENOMEM when the PHY array
 allocation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hezekiah Mogere Joseph Mayaka" <hmjm081106@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261224190911.678592-1-hmjm081106@gmail.com>
References: <20261224190911.678592-1-hmjm081106@gmail.com>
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
Date: Thu, 24 Dec 2026 19:17:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: leapraid: missing Fixes trailer for allocation errno fix
--

commit 0f3deba652267868883cd610f58dbdc25c0537c8
Author: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>

> scsi: leapraid: return -ENOMEM when the PHY array allocation fails
>
> leapraid_internal_exp_add() returns -EPERM when allocating the
> expander PHY array fails. Return -ENOMEM instead, which is the error
> for a failed allocation.
>
> Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>

[Severity: Low]
This fixes an incorrect error code on allocation failure introduced by the
initial driver commit.  Should this include:

  Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224190911.6785=
92-1-hmjm081106@gmail.com?part=3D1
